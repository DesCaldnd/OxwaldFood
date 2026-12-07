from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]
WORKFLOW = (ROOT / ".github/workflows/release.yml").read_text(encoding="utf-8")
RELEASE_TOOL = (ROOT / "tools/release.dart").read_text(encoding="utf-8")
RELEASE_SCRIPT = (ROOT / "tools/release_android.sh").read_text(encoding="utf-8")
DART_RELEASE = "dart --packages=mobile/.dart_tool/package_config.json run tools/release.dart"


class ReleaseWorkflowTests(unittest.TestCase):
    def test_all_direct_dart_entrypoints_use_mobile_package_config(self):
        self.assertEqual(WORKFLOW.count(DART_RELEASE + " verify"), 2)
        self.assertNotIn("dart run tools/release.dart", WORKFLOW)
        self.assertIn(
            DART_RELEASE + ' "$stage" "$dist" "$version" "$build" "$url"',
            RELEASE_SCRIPT,
        )
        self.assertNotIn("dart run tools/release.dart", RELEASE_SCRIPT)

    def test_package_has_no_publish_or_oidc_permissions(self):
        package = WORKFLOW.split("\n  publish:\n", 1)[0]
        self.assertIn("permissions:\n  contents: read", package)
        self.assertNotIn("contents: write", package)
        self.assertNotIn("id-token: write", package)
        self.assertNotIn("release_android.sh preflight", package)
        self.assertNotIn("release_android.sh publish", package)

    def test_publish_uses_only_builtin_github_and_oidc_tokens(self):
        publish = WORKFLOW.split("\n  publish:\n", 1)[1]
        self.assertIn("contents: write", publish)
        self.assertIn("id-token: write", publish)
        self.assertIn("GH_TOKEN: ${{ github.token }}", publish)
        self.assertIn("environment: android-release", publish)
        self.assertLess(publish.index("release_android.sh preflight"), publish.index("publish_github_release.py publish"))
        self.assertLess(publish.index("publish_github_release.py publish"), publish.index("release_android.sh publish"))

    def test_legacy_tokens_and_refresh_are_not_requirements(self):
        combined = WORKFLOW + RELEASE_TOOL
        for name in (
            "FOOD_GITHUB_RELEASE_TOKEN",
            "OXWALD_PASS_RELEASE_TOKEN",
            "OXWALD_PASS_REFRESH_TOKEN",
            "FOOD_GITHUB_SECRET_UPDATE_TOKEN",
        ):
            self.assertNotIn(name, combined)
        self.assertNotIn("offline_access", RELEASE_TOOL)

    def test_exact_oidc_contract(self):
        self.assertIn("https://oxwald.ru/pass/releases/oxwald.food", RELEASE_TOOL)
        self.assertIn("'sourceSha': sourceSha", RELEASE_TOOL)
        for field in (
            "version",
            "buildNumber",
            "platform",
            "downloadUrl",
            "sha256",
            "signatureEd25519",
            "changelog",
        ):
            self.assertIn(f"'{field}'", RELEASE_TOOL)
        self.assertIn("_exactReadback", RELEASE_TOOL)
        self.assertIn("ACTIONS_ID_TOKEN_REQUEST_URL", RELEASE_TOOL)
        self.assertIn("ACTIONS_ID_TOKEN_REQUEST_TOKEN", RELEASE_TOOL)


if __name__ == "__main__":
    unittest.main()
