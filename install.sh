#!/bin/sh
# Scailout Mac 앱 설치: curl -fsSL https://raw.githubusercontent.com/team-in10s/scailout-desktop/main/install.sh | sh
# 자동 업데이트와 같은 매니페스트(updates/latest.json)의 앱을 받아 응용 프로그램 폴더에 넣고 연다.
set -eu
MANIFEST=https://raw.githubusercontent.com/team-in10s/scailout-desktop/main/updates/latest.json
[ "$(uname -s)" = Darwin ] || { echo "Mac 에서만 설치할 수 있어요." >&2; exit 1; }
[ "$(uname -m)" = arm64 ] || { echo "Apple silicon(M1 이상) Mac 전용이에요." >&2; exit 1; }

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
curl -fsSL "$MANIFEST" -o "$TMP/latest.json"
URL=$(plutil -extract platforms.darwin-aarch64.url raw -o - "$TMP/latest.json")
VER=$(plutil -extract version raw -o - "$TMP/latest.json")
case "$URL" in https://github.com/team-in10s/scailout-desktop/releases/download/*) ;; *) echo "설치 주소가 이상해요: $URL" >&2; exit 1 ;; esac

echo "Scailout $VER 받는 중…"
curl -fL --progress-bar "$URL" -o "$TMP/app.tar.gz"
tar -xzf "$TMP/app.tar.gz" -C "$TMP"
codesign --verify --deep --strict "$TMP/Scailout.app"

DEST=/Applications
[ -w "$DEST" ] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }
osascript -e 'quit app "Scailout"' >/dev/null 2>&1 || true
rm -rf "$DEST/Scailout.app"
mv "$TMP/Scailout.app" "$DEST/"
echo "설치했어요: $DEST/Scailout.app ($VER). 앱을 열어요."
open "$DEST/Scailout.app"
