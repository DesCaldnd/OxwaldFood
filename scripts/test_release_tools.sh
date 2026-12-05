#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p code-rules-tools
python -B -m unittest discover -s tools/tests -p 'test_*.py'
bash -n tools/release_android.sh scripts/test_release_tools.sh
python -B tools/oxwaldpass_registration.py > code-rules-tools/registration-dry-run.json
python -B tools/publish_github_release.py version
if command -v flutter >/dev/null 2>&1; then
  (cd mobile && flutter test --no-pub ../tools/release_tool_test.dart)
else
  echo 'Flutter is unavailable; Dart tests were not run.' >&2
fi
if command -v java >/dev/null 2>&1; then
  FOOD_TEST_JAVA=1 python -B -m unittest tools.tests.test_release_tools.JavaSignatureTests
else
  echo 'Java is unavailable; Ed25519 integration test was not run.' >&2
fi
