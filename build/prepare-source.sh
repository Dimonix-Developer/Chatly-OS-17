#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck disable=SC1091
source "$ROOT/build/config.env"

if ! command -v repo >/dev/null 2>&1; then
  echo "Missing 'repo' launcher. Install Google's Android repo tool on the Linux build host." >&2
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "Missing git." >&2
  exit 1
fi

WORKSPACE="${CHATLY_ANDROID_WORKSPACE:-$ROOT/../android17-aosp}"
mkdir -p "$WORKSPACE"
cd "$WORKSPACE"

if [[ ! -d .repo ]]; then
  repo init -u "$ANDROID_MANIFEST_URL" -b "$ANDROID_BRANCH" --depth=1
fi

repo sync -c --no-tags --force-sync -j"${REPO_JOBS:-8}"

echo
echo "AOSP source checkout is ready at: $WORKSPACE"
echo "This step only downloads source; it does not build or create a bootable ZIP."
