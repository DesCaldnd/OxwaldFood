import base64
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
import zipfile
from contextlib import redirect_stdout
from unittest import mock

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO))
from tools import oxwaldpass_registration as registration
from tools import publish_github_release as release

TEMP_ROOT = REPO / "code-rules-tools"
TEMP_ROOT.mkdir(exist_ok=True)


class VersionTests(unittest.TestCase):
    def test_version_requires_stable_semver_and_bounded_build(self):
        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as temporary:
            root = Path(temporary)
            mobile = root / "mobile"
            mobile.mkdir()
            (mobile / "pubspec.yaml").write_text("version: 1.2.3+42\n")
            self.assertEqual(release.configuration(root), ("1.2.3", "42"))
            (mobile / "pubspec.yaml").write_text("version: 1.2.3-rc1+42\n")
            with self.assertRaises(ValueError):
                release.configuration(root)

    def test_release_url_and_manifest_identity_are_fixed(self):
        self.assertEqual(
            release.release_url("1.2.3"),
            "https://github.com/DesCaldnd/OxwaldFood/releases/download/v1.2.3/OxwaldFood-android.apk",
        )
        self.assertEqual(release.ASSETS, (release.APK, "SHA256SUMS", release.SIGNATURE))
        payload = registration.registration_payload()
        self.assertEqual(payload["app_id"], "oxwald.food")
        self.assertEqual(payload["manifest_json"]["androidPackage"], "ru.oxwald.food")
        self.assertEqual(payload["manifest_json"]["uriScheme"], "oxwald-food")


class ArtifactVerificationTests(unittest.TestCase):
    def test_dart_verifier_uses_mobile_package_config(self):
        commit = "a" * 40
        calls = []

        def command(*args):
            calls.append(args)
            return commit if args[:2] == ("git", "rev-parse") else ""

        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as temporary:
            dist = Path(temporary)
            (dist / "SOURCE_COMMIT").write_text(commit + "\n", encoding="ascii")
            with mock.patch.object(release, "verify_apk"), \
                    mock.patch.object(release, "dart_executable", return_value="dart"), \
                    mock.patch.object(release, "command", command):
                self.assertEqual(release.verify_artifact(dist, "1.2.3", "42"), commit)

        self.assertEqual(calls, [
            ("git", "rev-parse", "--verify", "HEAD"),
            (
                "dart", "--packages=mobile/.dart_tool/package_config.json",
                "run", "tools/release.dart", "verify", str(dist),
            ),
        ])


class ApkVerificationTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory(dir=TEMP_ROOT)
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name)
        self.apk = self.root / release.APK
        with zipfile.ZipFile(self.apk, "w") as archive:
            for abi in release.ABIS:
                for library in ("libflutter.so", "libapp.so"):
                    archive.writestr(f"lib/{abi}/{library}", b"fixture")
        self.tools = self.root / "sdk/build-tools/36.0.0"
        self.tools.mkdir(parents=True)

    def test_requires_certificate_pin_before_invoking_android_tools(self):
        with mock.patch.dict(os.environ, {"ANDROID_HOME": str(self.root / "sdk")}, clear=False):
            os.environ.pop("OXWALDFOOD_ANDROID_CERT_SHA256", None)
            with self.assertRaisesRegex(ValueError, "CERT_SHA256"):
                release.verify_apk(self.apk, "1.2.3", "42")

    def test_checks_package_signer_and_universal_flutter_libraries(self):
        calls = []

        def command(*args):
            calls.append(args)
            if "verify" in args:
                return "Signer #1 certificate SHA-256 digest: " + "a" * 64
            return "package: name='ru.oxwald.food' versionCode='42' versionName='1.2.3'"

        environment = {
            "ANDROID_HOME": str(self.root / "sdk"),
            "OXWALDFOOD_ANDROID_CERT_SHA256": "a" * 64,
        }
        with mock.patch.dict(os.environ, environment, clear=False), mock.patch.object(release, "command", command):
            release.verify_apk(self.apk, "1.2.3", "42")
        self.assertEqual(len(calls), 2)
        with zipfile.ZipFile(self.apk, "a") as archive:
            archive.writestr("placeholder", b"x")
        with mock.patch.dict(os.environ, environment, clear=False), mock.patch.object(release, "command", command):
            with self.assertRaisesRegex(ValueError, "package and version"):
                release.verify_apk(self.apk, "1.2.3", "41")


class RegistrationTests(unittest.TestCase):
    @staticmethod
    def existing():
        return {
            "app_id": "oxwald.food",
            "tier": "ECOSYSTEM",
            "name": "old",
            "accent_hex": "#000000",
            "redirect_uris": ["oxwald-sso://android", "custom://owner"],
            "allowed_scopes": ["openid", "profile", "email", "pulse:write"],
            "manifest_json": {"appId": "oxwald.food", "ownerField": "preserved", "updatedAt": "server"},
        }

    def test_preserves_oauth_and_unknown_manifest_fields_and_reports_exact_diff(self):
        current = self.existing()
        desired = registration.registration_payload(current)
        self.assertEqual(desired["redirect_uris"], current["redirect_uris"])
        self.assertEqual(desired["allowed_scopes"], current["allowed_scopes"])
        self.assertEqual(desired["manifest_json"]["ownerField"], "preserved")
        self.assertEqual(
            registration.changed_fields(current, desired),
            ["name", "accent_hex", "manifest_json.accentHex", "manifest_json.androidPackage",
             "manifest_json.description", "manifest_json.emittedEvents", "manifest_json.name",
             "manifest_json.platforms", "manifest_json.pulseViewSpec", "manifest_json.supportedActions",
             "manifest_json.tier", "manifest_json.uriScheme"],
        )

    def test_apply_reads_back_and_repeat_is_noop(self):
        class Fixture:
            def __init__(self, record):
                self.record = record
                self.writes = []

            def current(self, token):
                return self.record

            def request(self, method, path, *, token=None, body=None, status=200):
                self.writes.append((method, path, status))
                self.record = {**body, "manifest_json": {**body["manifest_json"], "updatedAt": "new"}}
                return self.record

        client = Fixture(self.existing())
        with redirect_stdout(io.StringIO()) as output:
            self.assertFalse(registration.synchronize(client, "fixture-token", apply=False))
            self.assertEqual(client.writes, [])
            self.assertTrue(registration.synchronize(client, "fixture-token", apply=True))
            self.assertTrue(registration.synchronize(client, "fixture-token", apply=True))
        self.assertEqual(client.writes, [("POST", "/api/v1/admin/apps", 201)])
        self.assertNotIn("fixture-token", output.getvalue())

    def test_readback_mismatch_is_rejected(self):
        class BadReadback:
            def current(self, token):
                return None

            def request(self, method, path, **kwargs):
                return {"app_id": "oxwald.food"}

        with self.assertRaisesRegex(registration.RegistrationError, "readback differs"):
            registration.synchronize(BadReadback(), "fixture-token", apply=True)


class FoodTrustAnchorTests(unittest.TestCase):
    def test_public_raw32_matches_private_over_local_test_digest(self):
        private_path = REPO / "code-rules-tools/private/food-release-ed25519.txt"
        if not private_path.exists():
            self.skipTest("Local-only Food release private key is unavailable")

        from cryptography.hazmat.primitives import serialization
        from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
        import hashlib

        public_path = REPO / "ecosystem/oxwaldfood-release-ed25519.b64"
        private_pem = base64.b64decode(private_path.read_text("ascii").strip(), validate=True)
        private = serialization.load_pem_private_key(private_pem, password=None)
        public_raw = base64.b64decode(public_path.read_text("ascii").strip(), validate=True)
        self.assertEqual(len(public_raw), 32)
        public = Ed25519PublicKey.from_public_bytes(public_raw)
        digest = hashlib.sha256(b"OxwaldFood local trust-anchor test").digest()
        signature = private.sign(digest)
        self.assertEqual(len(signature), 64)
        public.verify(signature, digest)
        derived = private.public_key().public_bytes(serialization.Encoding.Raw, serialization.PublicFormat.Raw)
        self.assertEqual(public_raw, derived)


@unittest.skipUnless(os.name != "nt" and os.environ.get("FOOD_TEST_JAVA") == "1", "opt-in Java integration test")
class JavaSignatureTests(unittest.TestCase):
    def test_raw_digest_signature_round_trip_and_tamper_rejection(self):
        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as temporary:
            root = Path(temporary)
            fixture = REPO / "tools/tests/ReleaseSignatureFixture.java"
            result = subprocess.run(
                ["java", str(fixture), str(REPO / "tools/AndroidReleaseSignature.java"), str(root)],
                capture_output=True, text=True, check=False,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual((root / release.SIGNATURE).stat().st_size, 64)


class GithubPublicationTests(unittest.TestCase):
    def test_builtin_actions_token_publish_and_retry_without_clobber(self):
        commit = "a" * 40
        state = {"tag": "", "release": "", "assets": set(), "writes": []}

        def command(*args):
            if args[:2] == ("gh", "api"):
                path = args[3] if args[2] == "--paginate" else args[2]
                if path == "repos/DesCaldnd/OxwaldFood":
                    self.assertEqual(
                        args,
                        ("gh", "api", path, "--jq", ".private == false"),
                    )
                    return "true"
                if path.endswith("/releases?per_page=100"):
                    return state["release"]
                if path.endswith("/git/matching-refs/tags/v1.2.3"):
                    return state["tag"]
                if path.endswith("/commits/main") or path.endswith("/commits/v1.2.3"):
                    return state["tag"] or commit
                if path.endswith("/git/refs"):
                    state["tag"] = commit
                    state["writes"].append("tag")
                    return ""
            if args[:3] == ("gh", "release", "create"):
                state["release"] = "draft"
                state["writes"].append("draft")
                return ""
            if args[:3] == ("gh", "release", "view"):
                return "\n".join(sorted(state["assets"]))
            if args[:3] == ("gh", "release", "download"):
                return ""
            if args[:3] == ("gh", "release", "upload"):
                self.assertNotIn("--clobber", args)
                state["assets"].update(Path(item).name for item in args[6:])
                state["writes"].append("upload")
                return ""
            if args[:3] == ("gh", "release", "edit"):
                state["release"] = "public"
                state["writes"].append("public")
                return ""
            if args[0] == "curl":
                Path(args[args.index("--output") + 1]).write_bytes(b"fixture")
                return ""
            raise AssertionError(args)

        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as temporary:
            dist = Path(temporary)
            with mock.patch.object(release, "verify_artifact", return_value=commit), \
                    mock.patch.object(release, "same_file", return_value=True), \
                    mock.patch.object(release, "command", command):
                release.publish(dist, "1.2.3", "42")
                self.assertEqual(state["writes"], ["tag", "draft", "upload", "public"])
                state["writes"] = []
                release.publish(dist, "1.2.3", "42")
                self.assertEqual(state["writes"], [])

    def test_private_repository_is_rejected_before_any_mutation(self):
        calls = []

        def command(*args):
            calls.append(args)
            return "false"

        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as temporary:
            with mock.patch.object(release, "verify_artifact", return_value="a" * 40), \
                    mock.patch.object(release, "command", command):
                with self.assertRaisesRegex(ValueError, "public OxwaldFood repo"):
                    release.publish(Path(temporary), "1.2.3", "42")

        self.assertEqual(calls, [
            (
                "gh", "api", "repos/DesCaldnd/OxwaldFood",
                "--jq", ".private == false",
            ),
        ])


if __name__ == "__main__":
    unittest.main()
