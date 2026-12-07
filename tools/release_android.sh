#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 2 || ( $1 != preflight && $1 != publish ) ]]; then
  echo 'Usage: release_android.sh preflight|publish DIRECTORY' >&2
  exit 2
fi

stage=$1
dist=$2
release=$(python -B tools/publish_github_release.py version)
read -r version build <<< "$release"
url="https://github.com/DesCaldnd/OxwaldFood/releases/download/v$version/OxwaldFood-android.apk"

dart --packages=mobile/.dart_tool/package_config.json run tools/release.dart "$stage" "$dist" "$version" "$build" "$url"
