// Package auth contains Food-specific authentication helpers. Token validation
// itself is provided by github.com/DesCaldnd/OxwaldApi/go/auth.
package auth

import (
	"crypto/rand"
	"encoding/base64"
)

// GenerateShareToken creates a 24-character URL-safe token (18 random bytes)
// for the public, revocable shopping-list web sharing flow.
func GenerateShareToken() (string, error) {
	b := make([]byte, 18)
	if _, err := rand.Read(b); err != nil {
		return "", err
	}
	return base64.RawURLEncoding.EncodeToString(b), nil
}
