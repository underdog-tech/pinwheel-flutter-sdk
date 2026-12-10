#!/usr/bin/env bash
# Vendors a pinned PinwheelSDK.xcframework into this wrapper repo so CocoaPods
# installs no longer depend on CocoaPods trunk (read-only since Dec 2, 2026).
# Also writes ios/pinwheel/Frameworks/pinwheel-ios-sdk.lock, which scripts/check-ios-sdk.sh
# verifies in CI.
#
# Usage:
#   scripts/sync-ios-sdk.sh <tag>                              # Sync an immutable pinwheel-ios-sdk release tag (e.g. 4.1.1)
#   scripts/sync-ios-sdk.sh <path/to/PinwheelSDK.xcframework>  # Local dress-rehearsal build (intentionally fails CI if committed)
set -euo pipefail

ARG="${1:?usage: sync-ios-sdk.sh <tag|local-xcframework-path>}"
# Resolve local directory paths against the caller's cwd before changing to repo root.
LOCAL_SRC=""
if [[ -d "$ARG" ]]; then
  LOCAL_SRC="$(cd "$ARG" && pwd -P)"
fi

cd "$(dirname "${BASH_SOURCE[0]}")/.."
DEST_DIR="ios/pinwheel/Frameworks"
REPO_URL="https://github.com/underdog-tech/pinwheel-ios-sdk.git"
TMP="$(mktemp -d)"
STAGED=""
BACKUP=""
cleanup() {
  if [[ -n "$BACKUP" && -d "$BACKUP" && ! -d "$DEST_DIR/PinwheelSDK.xcframework" ]]; then
    mv "$BACKUP" "$DEST_DIR/PinwheelSDK.xcframework" 2>/dev/null || true
  fi
  rm -rf "$TMP" ${STAGED:+"$STAGED"} ${BACKUP:+"$BACKUP"}
}
trap cleanup EXIT

install_framework() {
  local src="$1"
  local tag="$2"
  local tree="$3"

  mkdir -p "$DEST_DIR"
  STAGED="$(mktemp -d "$DEST_DIR/.PinwheelSDK.staging.XXXXXX")"
  cp -R "$src" "$STAGED/PinwheelSDK.xcframework"
  printf 'tag=%s\ntree=%s\n' "$tag" "$tree" > "$STAGED/pinwheel-ios-sdk.lock"

  if [[ -d "$DEST_DIR/PinwheelSDK.xcframework" ]]; then
    BACKUP="$DEST_DIR/.PinwheelSDK.backup.$$"
    rm -rf "$BACKUP"
    mv "$DEST_DIR/PinwheelSDK.xcframework" "$BACKUP"
  fi

  mv "$STAGED/PinwheelSDK.xcframework" "$DEST_DIR/PinwheelSDK.xcframework"
  mv "$STAGED/pinwheel-ios-sdk.lock" "$DEST_DIR/pinwheel-ios-sdk.lock"
  if [[ -n "$BACKUP" ]]; then
    rm -rf "$BACKUP"
    BACKUP=""
  fi
}

# Local path mode: validates and stages an unreleased local xcframework before
# swapping it into DEST_DIR, so passing the existing destination or an invalid
# directory can never delete the current binary. Writes tag=local / tree=local
# so check-ios-sdk.sh blocks accidental commits.
if [[ -n "$LOCAL_SRC" ]]; then
  if [[ ! -f "$LOCAL_SRC/Info.plist" ]] \
    || ! grep -q '<string>XFWK</string>' "$LOCAL_SRC/Info.plist" \
    || ! grep -q '<key>AvailableLibraries</key>' "$LOCAL_SRC/Info.plist"; then
    echo "ERROR: $LOCAL_SRC does not look like a valid XCFramework (invalid or missing Info.plist)." >&2
    exit 1
  fi
  install_framework "$LOCAL_SRC" "local" "local"
  echo "Vendored local PinwheelSDK from $LOCAL_SRC (uncommittable dress-rehearsal build)"
  exit 0
fi

# Fetch the explicit immutable upstream git tag ref (prevents a same-named branch
# from shadowing a tag). GIT_TERMINAL_PROMPT=0 fails fast instead of hanging in CI.
git init --quiet "$TMP/ios-sdk"
GIT_TERMINAL_PROMPT=0 git -C "$TMP/ios-sdk" fetch --quiet --depth 1 \
  "$REPO_URL" "refs/tags/$ARG:refs/tags/$ARG"
GIT_TERMINAL_PROMPT=0 git -C "$TMP/ios-sdk" checkout --quiet "refs/tags/$ARG"
TREE="$(git -C "$TMP/ios-sdk" rev-parse "refs/tags/$ARG^{commit}:PinwheelSDK.xcframework")"

install_framework "$TMP/ios-sdk/PinwheelSDK.xcframework" "$ARG" "$TREE"
echo "Vendored PinwheelSDK $ARG (tree $TREE)"
