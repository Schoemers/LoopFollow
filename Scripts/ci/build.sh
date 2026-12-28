#!/bin/bash
# Build and archive a signed IPA via fastlane.
# Usage: build.sh [lane]  (defaults to "build_LoopFollow")
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${script_dir}/lib.sh"

lane="${1:-build_LoopFollow}"

lf_require_env TEAMID GH_PAT MATCH_PASSWORD FASTLANE_KEY_ID FASTLANE_ISSUER_ID FASTLANE_KEY

echo "::group::Building and archiving (${lane})"
bundle exec fastlane "$lane" || lf_die "$LF_E_BUILD" "fastlane ${lane} failed."
echo "::endgroup::"

echo "Build complete."
