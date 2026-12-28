#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:?Usage: $0 <version> [vanilla|caffeinated]}"
VARIANT="${2:-vanilla}"
VERSION="${VERSION#v}"

UPSTREAM_APP_ID="io.github.universal_debloater_alliance.universal-android-debloater-next-generation"
APPDIR="AppDir-${VARIANT}"

case "$VARIANT" in
  vanilla)
    APP_ID="$UPSTREAM_APP_ID"
    DESKTOP_SRC="resources/linux/${UPSTREAM_APP_ID}.desktop"
    ICON_SRC="resources/assets/logo-light.png"
    OUT_NAME="UAD-ng-${VERSION}-x86_64.AppImage"
    ;;
  caffeinated)
    APP_ID="${UPSTREAM_APP_ID}-caffeinated"
    DESKTOP_SRC="caffeinated/${APP_ID}.desktop"
    ICON_SRC="caffeinated/icon.png"
    OUT_NAME="UAD-ng-Caffeinated-${VERSION}-x86_64.AppImage"
    ;;
  *)
    echo "Unknown variant: $VARIANT (expected 'vanilla' or 'caffeinated')" >&2
    exit 1
    ;;
esac

rm -rf "$APPDIR"
mkdir -p \
  "$APPDIR/usr/bin" \
  "$APPDIR/usr/share/applications" \
  "$APPDIR/usr/share/icons/hicolor/512x512/apps" \
  "$APPDIR/usr/share/metainfo"

# Install uad-ng binary
install -Dm755 target/release/uad-ng "$APPDIR/usr/bin/uad-ng"

# Download and bundle Google platform-tools adb
curl -fsSL -o "platform-tools-${VARIANT}.zip" "https://dl.google.com/android/repository/platform-tools-latest-linux.zip"
unzip -q -o "platform-tools-${VARIANT}.zip" "platform-tools/adb" -d "pt-${VARIANT}"
install -Dm755 "pt-${VARIANT}/platform-tools/adb" "$APPDIR/usr/bin/adb"
rm -rf "pt-${VARIANT}" "platform-tools-${VARIANT}.zip"

# Desktop entry and icon
install -Dm644 "$DESKTOP_SRC" "$APPDIR/${APP_ID}.desktop"
install -Dm644 "$DESKTOP_SRC" "$APPDIR/usr/share/applications/${APP_ID}.desktop"

install -Dm644 "$ICON_SRC" "$APPDIR/${APP_ID}.png"
install -Dm644 "$ICON_SRC" "$APPDIR/.DirIcon"
install -Dm644 "$ICON_SRC" "$APPDIR/usr/share/icons/hicolor/512x512/apps/${APP_ID}.png"

# AppStream metadata
METAINFO_DST="$APPDIR/usr/share/metainfo/${APP_ID}.metainfo.xml"
install -Dm644 "resources/linux/${UPSTREAM_APP_ID}.metainfo.xml" "$METAINFO_DST"
if [[ "$VARIANT" == "caffeinated" ]]; then
  sed -i \
    -e "s|<id>${UPSTREAM_APP_ID}</id>|<id>${APP_ID}</id>|" \
    -e "s|<name>Universal Android Debloater Next Generation</name>|<name>UAD-ng Caffeinated</name>|" \
    -e "s|<launchable type=\"desktop-id\">${UPSTREAM_APP_ID}.desktop</launchable>|<launchable type=\"desktop-id\">${APP_ID}.desktop</launchable>|" \
    "$METAINFO_DST"
fi

# AppRun: prepend bundled usr/bin to PATH so bundled adb is available out of the box
cat << 'EOF' > "$APPDIR/AppRun"
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
export PATH="$HERE/usr/bin:${PATH:-}"
exec "$HERE/usr/bin/uad-ng" "$@"
EOF
chmod 755 "$APPDIR/AppRun"

# Download appimagetool and build AppImage
TOOL="appimagetool-${VARIANT}-x86_64.AppImage"
curl -fsSL -o "$TOOL" "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
chmod +x "$TOOL"

ARCH=x86_64 APPIMAGE_EXTRACT_AND_RUN=1 "./${TOOL}" --no-appstream "$APPDIR" "$OUT_NAME"
sha256sum "$OUT_NAME" > "${OUT_NAME}.sha256"

rm -f "$TOOL"
rm -rf "$APPDIR"
echo "Packaged ${OUT_NAME} and ${OUT_NAME}.sha256"
