#!/usr/bin/env python3
"""Dry-run, check, or register only OxwaldFood in the Pass owner catalog."""

import argparse
import json
import os
from pathlib import Path
import re
import urllib.error
import urllib.request

ISSUER = "https://oxwald.ru/pass"
CATALOG = "/api/v1/admin/apps"
APP_ID = "oxwald.food"
TIER = "ECOSYSTEM"
MANIFEST = Path(__file__).resolve().parents[1] / "ecosystem" / "app-manifest.json"
DEFAULT_REDIRECTS = ["oxwald-sso://android"]
DEFAULT_SCOPES = ["openid", "profile", "email"]
COMPARISON_FIELDS = ("app_id", "name", "tier", "accent_hex", "redirect_uris", "allowed_scopes")
READ_LIMIT = 4 * 1024 * 1024


class RegistrationError(Exception):
    pass


def _object(value):
    if not isinstance(value, dict):
        raise RegistrationError("OxwaldPass returned unexpected JSON.")
    return value


class _NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, request, file, status, message, headers, new_url):
        return None


class PassAdmin:
    def __init__(self):
        self._opener = urllib.request.build_opener(_NoRedirect)

    def request(self, method, path, *, token=None, body=None, status=200):
        headers = {"Accept": "application/json"}
        if token:
            headers["Authorization"] = f"Bearer {token}"
        data = None
        if body is not None:
            headers["Content-Type"] = "application/json"
            data = json.dumps(body, ensure_ascii=False).encode("utf-8")
        request = urllib.request.Request(ISSUER + path, method=method, data=data, headers=headers)
        try:
            with self._opener.open(request, timeout=15) as response:
                if response.status != status:
                    raise RegistrationError(f"Unexpected OxwaldPass status HTTP {response.status}.")
                raw = response.read(READ_LIMIT + 1)
        except urllib.error.HTTPError as error:
            if error.code == 401:
                raise RegistrationError("An active app-specific owner token is required (HTTP 401).") from None
            if error.code == 403:
                raise RegistrationError("OxwaldPass restricted this operation to the owner (HTTP 403).") from None
            raise RegistrationError(f"OxwaldPass returned HTTP {error.code}.") from None
        except (urllib.error.URLError, OSError):
            raise RegistrationError("OxwaldPass is unavailable.") from None
        if len(raw) > READ_LIMIT:
            raise RegistrationError("OxwaldPass response exceeds the expected size.")
        try:
            return _object(json.loads(raw))
        except (UnicodeError, ValueError):
            raise RegistrationError("OxwaldPass returned invalid JSON.") from None

    def current(self, token):
        rows = self.request("GET", CATALOG, token=token).get("apps")
        if not isinstance(rows, list) or not all(isinstance(row, dict) for row in rows):
            raise RegistrationError("OxwaldPass returned an invalid application list.")
        matches = [row for row in rows if row.get("app_id") == APP_ID]
        if len(matches) > 1:
            raise RegistrationError("OxwaldPass returned duplicate OxwaldFood entries.")
        return matches[0] if matches else None


def _oauth_field(existing, name):
    values = existing.get(name)
    if not isinstance(values, list) or not all(isinstance(value, str) for value in values):
        raise RegistrationError(f"Cannot preserve the live OxwaldFood {name} field.")
    return values.copy()


def _catalog_manifest(existing):
    value = existing.get("manifest_json") if existing is not None else None
    result = {} if value is None else _object(value).copy()
    result.pop("updatedAt", None)
    result.pop("updated_at", None)
    return result


def registration_payload(existing=None, manifest_path=MANIFEST):
    manifest = _object(json.loads(Path(manifest_path).read_text(encoding="utf-8")))
    expected = {"appId": APP_ID, "tier": "APP_TIER_ECOSYSTEM", "androidPackage": "ru.oxwald.food", "uriScheme": "oxwald-food"}
    if any(manifest.get(field) != value for field, value in expected.items()):
        raise RegistrationError("The source manifest has incorrect OxwaldFood identity metadata.")
    if existing is not None and (existing.get("app_id") != APP_ID or existing.get("tier") != TIER):
        raise RegistrationError("The existing registry entry is not the expected ecosystem app.")
    merged = _catalog_manifest(existing)
    for field in manifest:
        alias = re.sub(r"[A-Z]", lambda match: "_" + match[0].lower(), field)
        if alias != field:
            merged.pop(alias, None)
    merged.update(manifest)
    return {
        "app_id": APP_ID,
        "name": manifest["name"],
        "tier": TIER,
        "accent_hex": manifest["accentHex"],
        "redirect_uris": DEFAULT_REDIRECTS.copy() if existing is None else _oauth_field(existing, "redirect_uris"),
        "allowed_scopes": DEFAULT_SCOPES.copy() if existing is None else _oauth_field(existing, "allowed_scopes"),
        "manifest_json": merged,
    }


def changed_fields(existing, desired):
    if existing is None:
        return ["registration"]
    changes = [field for field in COMPARISON_FIELDS if existing.get(field) != desired[field]]
    current_manifest = _catalog_manifest(existing)
    desired_manifest = desired["manifest_json"]
    keys = set(current_manifest) | set(desired_manifest)
    changes.extend(f"manifest_json.{field}" for field in sorted(keys) if current_manifest.get(field) != desired_manifest.get(field))
    return changes


def synchronize(client, token, *, apply):
    existing = client.current(token)
    desired = registration_payload(existing)
    changes = changed_fields(existing, desired)
    if not changes:
        print(f"{APP_ID}: catalog exactly matches; no write performed.")
        return True
    print(f"{APP_ID}: exact catalog diff: {', '.join(changes)}.", flush=True)
    if existing is not None:
        print(f"OAuth preserved: {len(desired['allowed_scopes'])} scopes, {len(desired['redirect_uris'])} redirect URIs.")
    if not apply:
        return False
    saved = client.request("POST", CATALOG, token=token, body=desired, status=201)
    if saved.get("app_id") != APP_ID:
        raise RegistrationError("The catalog returned an unexpected app ID.")
    readback = client.current(token)
    remaining = changed_fields(readback, desired)
    if remaining:
        raise RegistrationError(f"Catalog readback differs: {', '.join(remaining)}.")
    print(f"{APP_ID}: registered and verified by exact live readback.")
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--apply", action="store_true", help="Apply and verify catalog changes remotely.")
    modes.add_argument("--check", action="store_true", help="Read and compare the live catalog without writing.")
    args = parser.parse_args()
    try:
        if not (args.apply or args.check):
            print(json.dumps(registration_payload(), indent=2, ensure_ascii=True))
            return
        token = os.environ.get("OXWALD_PASS_OWNER_TOKEN")
        if not token:
            raise RegistrationError("Provide an app-specific owner token via OXWALD_PASS_OWNER_TOKEN.")
        if not synchronize(PassAdmin(), token, apply=args.apply):
            parser.exit(1)
    except RegistrationError as error:
        parser.exit(2, f"{error}\n")


if __name__ == "__main__":
    main()
