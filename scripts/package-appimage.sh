#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:?Usage: $0 <version>}"
VERSION="${VERSION#v}"

APP_ID="io.github.universal_debloater_alliance.universal-android-debloater-next-generation"
APPDIR="AppDir"
OUT_NAME="UAD-ng-${VERSION}-x86_64.AppImage"

rm -rf "$APPDIR"
mkdir -p \
  "$APPDIR/usr/bin" \
  "$APPDIR/usr/share/applications" \
  "$APPDIR/usr/share/icons/hicolor/512x512/apps" \
  "$APPDIR/usr/share/metainfo"

# Install uad-ng binary
install -Dm755 target/release/uad-ng "$APPDIR/usr/bin/uad-ng"

# Download and bundle Google platform-tools adb
curl -fsSL -o platform-tools.zip "https://dl.google.com/android/repository/platform-tools-latest-linux.zip"
unzip -q -o platform-tools.zip "platform-tools/adb"
install -Dm755 platform-tools/adb "$APPDIR/usr/bin/adb"
rm -rf platform-tools platform-tools.zip

# Desktop entry, icon, and AppStream metadata
install -Dm644 "resources/linux/${APP_ID}.desktop" "$APPDIR/${APP_ID}.desktop"
install -Dm644 "resources/linux/${APP_ID}.desktop" "$APPDIR/usr/share/applications/${APP_ID}.desktop"

install -Dm644 "resources/assets/logo-light.png" "$APPDIR/${APP_ID}.png"
install -Dm644 "resources/assets/logo-light.png" "$APPDIR/.DirIcon"
install -Dm644 "resources/assets/logo-light.png" "$APPDIR/usr/share/icons/hicolor/512x512/apps/${APP_ID}.png"

install -Dm644 "resources/linux/${APP_ID}.metainfo.xml" "$APPDIR/usr/share/metainfo/${APP_ID}.metainfo.xml"

# AppRun: prepend bundled usr/bin to PATH so bundled adb is available out of the box
cat << 'EOF' > "$APPDIR/AppRun"
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
export PATH="$HERE/usr/bin:${PATH:-}"
exec "$HERE/usr/bin/uad-ng" "$@"
EOF
chmod 755 "$APPDIR/AppRun"

# Download appimagetool and build AppImage
curl -fsSL -o appimagetool-x86_64.AppImage "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
chmod +x appimagetool-x86_64.AppImage

ARCH=x86_64 APPIMAGE_EXTRACT_AND_RUN=1 ./appimagetool-x86_64.AppImage --no-appstream "$APPDIR" "$OUT_NAME"
sha256sum "$OUT_NAME" > "${OUT_NAME}.sha256"

rm -f appimagetool-x86_64.AppImage
rm -rf "$APPDIR"
