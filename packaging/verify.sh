#!/bin/sh
set -eu

# Verify the packaged copy: Finder metadata added after signing can invalidate it.
mount=$(mktemp -d "${TMPDIR:-/tmp}/aerobliss.XXXXXXXX")
trap 'rmdir "$mount"' EXIT
hdiutil attach -readonly -noautoopen -nobrowse -mountpoint "$mount" "$1"
trap 'hdiutil detach "$mount" && rmdir "$mount"' EXIT
codesign --verify --deep --strict "$mount/$2.app"
if [ "${3:-}" = notarized ]; then
    spctl --assess --type execute -vv "$mount/$2.app"
fi
cmp Info.plist "$mount/$2.app/Contents/Info.plist"
cmp LICENSE "$mount/$2.app/Contents/Resources/LICENSE"
for name in classic modern; do
    cmp "art/$name-preview.jpg" "$mount/$2.app/Contents/Resources/$name-preview.jpg"
done
test -L "$mount/Applications"
test "$(readlink "$mount/Applications")" = /Applications
for name in castara pigeon-point paramin-hills-view paramin-sunset-view; do
    cmp "art/$name.jpeg" "$mount/$2.app/Contents/Resources/$name.jpeg"
    cmp "art/$name-welcome.jpg" "$mount/$2.app/Contents/Resources/$name-welcome.jpg"
done
cmp art/Viewer.icns "$mount/.VolumeIcon.icns"
test -s "$mount/.background.tiff"
test -s "$mount/.DS_Store"
