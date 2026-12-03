package scanner

import (
	"strconv"
	"strings"
	"time"

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
)

const gsByte = '\x1d'

// ParsedScan holds the structured result of parsing a raw barcode / DataMatrix string.
type ParsedScan struct {
	DetectedType      pb.ScanCodeType
	RawCleaned        string
	RawGTIN14         string
	ExtractedGTIN     string // normalized EAN-13 (or EAN-8 / UPC-A)
	SerialCode        string
	WeightGrams       int32
	WeightedPLUPrefix string
	HasExpiry         bool
	ExpiresAtUnix     int64
	CryptoTail        string
	ChecksumValid     bool
}

// NormalizeGTIN strips spaces and converts a 14-digit GTIN starting with '0' into EAN-13.
func NormalizeGTIN(gtin string) string {
	g := strings.TrimSpace(gtin)
	if len(g) == 14 && g[0] == '0' && isAllDigits(g) {
		return g[1:]
	}
	return g
}

// ParseScan detects and parses GS1 DataMatrix (Честный ЗНАК), supermarket weighted barcodes (20-29),
// and standard EAN-13 / EAN-8 / UPC-A barcodes.
func ParseScan(rawCode string, hint pb.ScanCodeType) ParsedScan {
	// Trim outer newlines/spaces while preserving internal GS (\x1D).
	cleaned := strings.Trim(rawCode, " \t\r\n")
	if cleaned == "" {
		return ParsedScan{DetectedType: pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED}
	}

	hadGS1Prefix := false
	for _, prefix := range []string{"]d2", "]C1", "]Q3", "]e0"} {
		if strings.HasPrefix(cleaned, prefix) {
			cleaned = cleaned[len(prefix):]
			hadGS1Prefix = true
			break
		}
	}
	for len(cleaned) > 0 && cleaned[0] == gsByte {
		cleaned = cleaned[1:]
		hadGS1Prefix = true
	}

	if isGS1Candidate(cleaned, hadGS1Prefix, hint) {
		parsed := parseGS1(cleaned)
		if parsed.ExtractedGTIN != "" || parsed.SerialCode != "" || parsed.HasExpiry {
			return parsed
		}
	}

	// Supermarket weighted barcode: 13 digits starting with 20..29.
	if len(cleaned) == 13 && isAllDigits(cleaned) && cleaned[0] == '2' &&
		(hint == pb.ScanCodeType_SCAN_CODE_TYPE_UNSPECIFIED || hint == pb.ScanCodeType_SCAN_CODE_TYPE_WEIGHTED_STORE) {
		plu := cleaned[0:7]
		grams, _ := strconv.Atoi(cleaned[7:12])
		return ParsedScan{
			DetectedType:      pb.ScanCodeType_SCAN_CODE_TYPE_WEIGHTED_STORE,
			RawCleaned:        cleaned,
			WeightedPLUPrefix: plu,
			WeightGrams:       int32(grams),
			ChecksumValid:     ValidateEAN13Checksum(cleaned),
		}
	}

	// Standard EAN-8, UPC-A (12), EAN-13, GTIN-14.
	if isAllDigits(cleaned) && (len(cleaned) == 8 || len(cleaned) == 12 || len(cleaned) == 13 || len(cleaned) == 14) {
		valid := true
		if len(cleaned) == 13 {
			valid = ValidateEAN13Checksum(cleaned)
		}
		return ParsedScan{
			DetectedType:  pb.ScanCodeType_SCAN_CODE_TYPE_EAN,
			RawCleaned:    cleaned,
			ExtractedGTIN: NormalizeGTIN(cleaned),
			ChecksumValid: valid,
		}
	}

	// Fallback if hint explicitly requested EAN or Chestny Znak.
	if hint == pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK {
		return parseGS1(cleaned)
	}
	return ParsedScan{
		DetectedType:  pb.ScanCodeType_SCAN_CODE_TYPE_EAN,
		RawCleaned:    cleaned,
		ExtractedGTIN: NormalizeGTIN(cleaned),
	}
}

func isGS1Candidate(s string, hadPrefix bool, hint pb.ScanCodeType) bool {
	if hint == pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK {
		return true
	}
	if hadPrefix {
		return true
	}
	if strings.ContainsRune(s, gsByte) {
		return true
	}
	// Raw Chestny Znak without GS1 prefix: starts with AI 01 + 14 digits + more data.
	if len(s) > 16 && strings.HasPrefix(s, "01") && isAllDigits(s[2:16]) {
		return true
	}
	return false
}

func parseGS1(s string) ParsedScan {
	res := ParsedScan{
		DetectedType:  pb.ScanCodeType_SCAN_CODE_TYPE_CHESTNY_ZNAK,
		RawCleaned:    s,
		ChecksumValid: true,
	}

	i := 0
	n := len(s)
	for i < n {
		// Skip GS separators between AIs.
		for i < n && s[i] == gsByte {
			i++
		}
		if i >= n {
			break
		}

		// 4-digit AIs first
		if i+4 <= n {
			ai4 := s[i : i+4]
			switch {
			case ai4 == "7003" && i+14 <= n && isAllDigits(s[i+4:i+14]):
				// YYMMDDHHMM
				if ts, ok := parseGS1DateTime(s[i+4 : i+14]); ok {
					res.HasExpiry = true
					res.ExpiresAtUnix = ts
				}
				i += 14
				continue
			case strings.HasPrefix(ai4, "310") && ai4[3] >= '0' && ai4[3] <= '3' && i+10 <= n && isAllDigits(s[i+4:i+10]):
				// 310n: net weight in kg with n decimal places (3103 = grams).
				rawVal, _ := strconv.Atoi(s[i+4 : i+10])
				decimals := int(ai4[3] - '0')
				mult := 1
				for d := decimals; d < 3; d++ {
					mult *= 10
				}
				res.WeightGrams = int32(rawVal * mult)
				i += 10
				continue
			case ai4 == "8005" && i+10 <= n && isAllDigits(s[i+4:i+10]):
				// Price per unit (fixed 6 digits)
				i += 10
				continue
			}
		}

		// 2-digit AIs
		if i+2 <= n {
			ai2 := s[i : i+2]
			switch ai2 {
			case "01":
				if i+16 <= n && isAllDigits(s[i+2:i+16]) {
					gtin14 := s[i+2 : i+16]
					res.RawGTIN14 = gtin14
					res.ExtractedGTIN = NormalizeGTIN(gtin14)
					i += 16
					continue
				}
			case "17":
				if i+8 <= n && isAllDigits(s[i+2:i+8]) {
					if ts, ok := parseGS1Date(s[i+2 : i+8]); ok && !res.HasExpiry {
						// Prefer 7003 (more precise) if already parsed, otherwise use 17.
						res.HasExpiry = true
						res.ExpiresAtUnix = ts
					}
					i += 8
					continue
				}
			case "11", "13", "15":
				// Production / packaging / best-before date (6 digits fixed)
				if i+8 <= n && isAllDigits(s[i+2:i+8]) {
					i += 8
					continue
				}
			case "21":
				// Variable-length serial number up to GS (\x1D) or heuristic crypto tail.
				start := i + 2
				end := findVarFieldEnd(s, start, true)
				res.SerialCode = s[start:end]
				i = end
				continue
			case "10":
				start := i + 2
				end := findVarFieldEnd(s, start, false)
				i = end
				continue
			case "91":
				start := i + 2
				end := findVarFieldEnd(s, start, false)
				if end == n && start+4 < n && strings.HasPrefix(s[start+4:], "92") {
					end = start + 4
				}
				res.CryptoTail += "91" + s[start:end]
				i = end
				continue
			case "92":
				start := i + 2
				end := findVarFieldEnd(s, start, false)
				res.CryptoTail += "92" + s[start:end]
				i = end
				continue
			case "93":
				start := i + 2
				end := findVarFieldEnd(s, start, false)
				res.CryptoTail += "93" + s[start:end]
				i = end
				continue
			}
		}

		// Unknown segment: skip to next GS or end to avoid infinite loops.
		nextGS := strings.IndexByte(s[i:], gsByte)
		if nextGS < 0 {
			break
		}
		i += nextGS + 1
	}

	return res
}

// findVarFieldEnd finds the end index of a variable-length GS1 AI field.
// When detectTail is true (used for AI 21), if no GS separator is present we also
// detect common Chestny Znak unseparated trailing AIs (93+4chars or 91+4chars+92...).
func findVarFieldEnd(s string, start int, detectTail bool) int {
	if rel := strings.IndexByte(s[start:], gsByte); rel >= 0 {
		return start + rel
	}
	if !detectTail {
		return len(s)
	}
	rest := s[start:]
	// Check for unseparated AI 91 (4 chars) + AI 92 (>= 16 chars)
	if idx := strings.Index(rest, "91"); idx > 0 && idx+8 < len(rest) && strings.HasPrefix(rest[idx+6:], "92") {
		return start + idx
	}
	// Check for unseparated AI 93 + 4-char crypto tail at the very end (common in Russian dairy/water).
	if len(rest) > 6 && rest[len(rest)-6:len(rest)-4] == "93" {
		return len(s) - 6
	}
	return len(s)
}

func parseGS1Date(yymmdd string) (int64, bool) {
	if len(yymmdd) != 6 || !isAllDigits(yymmdd) {
		return 0, false
	}
	yy, _ := strconv.Atoi(yymmdd[0:2])
	mm, _ := strconv.Atoi(yymmdd[2:4])
	dd, _ := strconv.Atoi(yymmdd[4:6])
	if mm < 1 || mm > 12 || dd < 0 || dd > 31 {
		return 0, false
	}
	year := 2000 + yy
	var t time.Time
	if dd == 0 {
		// GS1 spec: DD=00 means the last day of the given month.
		t = time.Date(year, time.Month(mm+1), 0, 23, 59, 59, 0, time.UTC)
	} else {
		t = time.Date(year, time.Month(mm), dd, 23, 59, 59, 0, time.UTC)
		if int(t.Month()) != mm || t.Day() != dd {
			return 0, false
		}
	}
	return t.Unix(), true
}

func parseGS1DateTime(yymmddhhmm string) (int64, bool) {
	if len(yymmddhhmm) != 10 || !isAllDigits(yymmddhhmm) {
		return 0, false
	}
	yy, _ := strconv.Atoi(yymmddhhmm[0:2])
	mm, _ := strconv.Atoi(yymmddhhmm[2:4])
	dd, _ := strconv.Atoi(yymmddhhmm[4:6])
	hh, _ := strconv.Atoi(yymmddhhmm[6:8])
	minVal, _ := strconv.Atoi(yymmddhhmm[8:10])
	if mm < 1 || mm > 12 || dd < 1 || dd > 31 || hh < 0 || hh > 23 || minVal < 0 || minVal > 59 {
		return 0, false
	}
	t := time.Date(2000+yy, time.Month(mm), dd, hh, minVal, 0, 0, time.UTC)
	if int(t.Month()) != mm || t.Day() != dd {
		return 0, false
	}
	return t.Unix(), true
}

// ValidateEAN13Checksum verifies the standard GS1 EAN-13 modulo-10 check digit.
func ValidateEAN13Checksum(code string) bool {
	if len(code) != 13 || !isAllDigits(code) {
		return false
	}
	sum := 0
	for i := 0; i < 12; i++ {
		d := int(code[i] - '0')
		if i%2 == 1 {
			sum += d * 3
		} else {
			sum += d
		}
	}
	check := (10 - (sum % 10)) % 10
	return check == int(code[12]-'0')
}

func isAllDigits(s string) bool {
	if len(s) == 0 {
		return false
	}
	for i := 0; i < len(s); i++ {
		if s[i] < '0' || s[i] > '9' {
			return false
		}
	}
	return true
}
