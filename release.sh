#!/bin/bash
# Universal DMG를 만든다. 사용법: ./release.sh [버전]   예: ./release.sh 0.1.2
# 결과: dist/DisplayToggle-<버전>.dmg, dist/DisplayToggle-<버전>.dmg.sha256
#
# 선택 환경변수 (Developer ID 서명 + 공증):
#   SIGN_IDENTITY  예: "Developer ID Application: Name (TEAMID)"  (없으면 ad-hoc 서명)
#   NOTARY_PROFILE `xcrun notarytool store-credentials`로 저장한 keychain profile 이름
#   BUILD_NUMBER   CFBundleVersion (기본 2)
set -euo pipefail
cd "$(dirname "$0")"

VERSION="${1:-${VERSION:-}}"
if [ -z "$VERSION" ]; then
    echo "사용법: ./release.sh <버전>  (예: ./release.sh 0.1.2)" >&2
    exit 1
fi
VERSION="${VERSION#v}"
if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "버전 형식 오류: '$VERSION' (예: 0.1.2)" >&2
    exit 1
fi
export VERSION
export SIGN_IDENTITY="${SIGN_IDENTITY:--}"

APP="DisplayToggle.app"
DIST="dist"
DMG="$DIST/DisplayToggle-$VERSION.dmg"

./build.sh

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
cp -R "$APP" "$STAGE/"
ln -s /Applications "$STAGE/Applications"

mkdir -p "$DIST"
rm -f "$DMG"
hdiutil create -volname "DisplayToggle" -srcfolder "$STAGE" -ov -format UDZO "$DMG" >/dev/null

if [ "$SIGN_IDENTITY" != "-" ]; then
    codesign --force --timestamp --sign "$SIGN_IDENTITY" "$DMG"
    if [ -n "${NOTARY_PROFILE:-}" ]; then
        # notarytool은 Invalid여도 0으로 끝날 수 있어 상태를 직접 확인한다.
        RESULT="$STAGE/notary.plist"
        xcrun notarytool submit "$DMG" --keychain-profile "$NOTARY_PROFILE" --wait \
            --output-format plist > "$RESULT" || true
        STATUS="$(/usr/libexec/PlistBuddy -c "Print :status" "$RESULT" 2>/dev/null || echo unknown)"
        if [ "$STATUS" != "Accepted" ]; then
            echo "공증 실패: 상태 $STATUS" >&2
            SUBMISSION_ID="$(/usr/libexec/PlistBuddy -c "Print :id" "$RESULT" 2>/dev/null || true)"
            if [ -n "$SUBMISSION_ID" ]; then
                xcrun notarytool log "$SUBMISSION_ID" --keychain-profile "$NOTARY_PROFILE" >&2 || true
            fi
            exit 1
        fi
        xcrun stapler staple "$DMG"
    else
        echo "경고: NOTARY_PROFILE이 없어 공증을 건너뜁니다." >&2
    fi
else
    echo "경고: ad-hoc 서명입니다. Gatekeeper가 첫 실행을 막을 수 있습니다 (공증 건너뜀)." >&2
fi

(cd "$DIST" && shasum -a 256 "$(basename "$DMG")" > "$(basename "$DMG").sha256")
echo "만든 파일: $DMG"
