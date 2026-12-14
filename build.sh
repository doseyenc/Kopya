#!/bin/zsh
# Kopya'yı derler (Universal: Apple Silicon + Intel).
#   ./build.sh           -> build/Kopya.app
#   ./build.sh install   -> ~/Applications'a kurar ve başlatır
#   ./build.sh zip       -> build/Kopya-macOS.zip (release için)
set -e
cd "$(dirname "$0")"
command -v swiftc >/dev/null || { echo "swiftc bulunamadı. Kurmak için: xcode-select --install"; exit 1; }

APP=build/Kopya.app
rm -rf build && mkdir -p $APP/Contents/MacOS $APP/Contents/Resources
for arch in arm64 x86_64; do
  swiftc -O -swift-version 5 -target $arch-apple-macos14.0 Sources/main.swift -o build/Kopya-$arch
done
lipo -create build/Kopya-arm64 build/Kopya-x86_64 -output $APP/Contents/MacOS/Kopya
rm build/Kopya-arm64 build/Kopya-x86_64
cp Info.plist $APP/Contents/

# Uygulama simgesi (SF Symbol'den üretilir)
swift scripts/icon.swift build/AppIcon.iconset >/dev/null 2>&1 \
  && iconutil -c icns build/AppIcon.iconset -o $APP/Contents/Resources/AppIcon.icns || true

# Ad-hoc imza (her derlemede Erişilebilirlik izni yeniden istenir)
codesign --force --deep --sign - $APP
echo "Derlendi: $APP"

case "$1" in
  install)
    pkill -x Kopya || true
    sleep 1
    mkdir -p ~/Applications
    rm -rf ~/Applications/Kopya.app
    cp -R $APP ~/Applications/
    open ~/Applications/Kopya.app
    echo "Kuruldu: ~/Applications/Kopya.app"
    ;;
  zip)
    ditto -c -k --keepParent $APP build/Kopya-macOS.zip
    echo "Paket: build/Kopya-macOS.zip"
    ;;
esac
