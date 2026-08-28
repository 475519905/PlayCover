#!/usr/bin/env zsh
set -euo pipefail

ROOT="${0:A:h:h}"
PLAYTOOLS="${ROOT:h}/PlayTools"
DERIVED="${TMPDIR%/}/PlayCoverWishHUD-DerivedData"
APP="$DERIVED/Build/Products/Release/PlayCover.app"
OUTPUT="$ROOT/build/PlayCover-WishHUD.app.zip"
SIGNED_OUTPUT="$DERIVED/PlayCover WishHUD.app"
XCFRAMEWORK="$ROOT/Carthage/Build/PlayTools.xcframework"

"$PLAYTOOLS/Scripts/build-wishhud-playtools.sh"

python3 - "$XCFRAMEWORK" "$OUTPUT" "$SIGNED_OUTPUT" <<'PY'
from pathlib import Path
import shutil
import sys

for value in sys.argv[1:]:
    path = Path(value)
    if path.is_dir():
        shutil.rmtree(path)
    elif path.exists():
        path.unlink()
PY

mkdir -p "$ROOT/Carthage/Build" "$ROOT/build"
ditto "$PLAYTOOLS/Carthage/Build/PlayTools.xcframework" "$XCFRAMEWORK"
xattr -cr "$XCFRAMEWORK"

FASTLANE=1 xcodebuild \
  -project "$ROOT/PlayCover.xcodeproj" \
  -scheme PlayCover \
  -configuration Release \
  -derivedDataPath "$DERIVED" \
  CODE_SIGN_IDENTITY=- \
  CODE_SIGNING_ALLOWED=NO \
  EXPANDED_CODE_SIGN_IDENTITY_NAME=- \
  clean build

test -d "$APP"
ditto "$APP" "$SIGNED_OUTPUT"
xattr -cr "$SIGNED_OUTPUT"
/usr/bin/codesign --force --deep --sign - "$SIGNED_OUTPUT"
/usr/bin/codesign --verify --deep --strict "$SIGNED_OUTPUT"
ditto -c -k --norsrc --noextattr --keepParent "$SIGNED_OUTPUT" "$OUTPUT"
