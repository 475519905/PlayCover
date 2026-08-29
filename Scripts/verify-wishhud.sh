#!/usr/bin/env zsh
set -euo pipefail

ROOT="${0:A:h:h}"
PLAYTOOLS="${ROOT:h}/PlayTools"
ARCHIVE="$ROOT/build/PlayCover-WishHUD.app.zip"
EXTRACT_ROOT="${TMPDIR%/}/PlayCoverWishHUD-Verification"
APP="$EXTRACT_ROOT/PlayCover WishHUD.app"
HISTORY="$HOME/Library/Containers/io.playcover.PlayCover.WishHUD/WishHUD/history-v1.json"

cd "$PLAYTOOLS"
swift test
swiftlint lint --quiet
Scripts/build-wishhud-playtools.sh
Scripts/verify-wishhud-playtools.sh

cd "$ROOT"
Scripts/build-wishhud.sh
test -f "$ARCHIVE"

python3 - "$EXTRACT_ROOT" <<'PY'
from pathlib import Path
import shutil
import sys

path = Path(sys.argv[1])
if path.exists():
    shutil.rmtree(path)
path.mkdir(parents=True)
PY

ditto -x -k "$ARCHIVE" "$EXTRACT_ROOT"
codesign --verify --deep --strict "$APP"
test "$(plutil -extract CFBundleIdentifier raw "$APP/Contents/Info.plist")" = \
  'io.playcover.PlayCover.WishHUD'
test "$(plutil -extract CFBundleDisplayName raw "$APP/Contents/Info.plist")" = \
  'PlayCover WishHUD'
test -f "$APP/Contents/Frameworks/PlayTools.framework/Versions/Current/Resources/Info.plist"
grep -a -q 'WishHUDCoordinator' "$APP/Contents/Frameworks/PlayTools.framework/PlayTools"
grep -a -q 'com.miHoYo.Yuanshen' "$APP/Contents/Frameworks/PlayTools.framework/PlayTools"

if grep -RIE 'authkey=[A-Za-z0-9%+/=_-]{16,}' "$ROOT/build" >/dev/null 2>&1; then
    print -u2 'Authenticated wish URL found in build output'
    exit 1
fi

if [[ -f "$HISTORY" ]]; then
    python3 - "$HISTORY" <<'PY'
import json
from pathlib import Path
import sys

def reject_secret_keys(value):
    if isinstance(value, dict):
        for key, child in value.items():
            lowered = key.lower()
            if any(word in lowered for word in ("auth", "token", "cookie", "url")):
                raise SystemExit(f"forbidden persisted key: {key}")
            reject_secret_keys(child)
    elif isinstance(value, list):
        for child in value:
            reject_secret_keys(child)

reject_secret_keys(json.loads(Path(sys.argv[1]).read_text()))
PY
fi

echo "WishHUD verification passed: $ARCHIVE"
