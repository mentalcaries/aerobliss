#!/bin/sh
set -eu

# Verify the packaged copy: Finder metadata added after signing can invalidate it.
mount=$(mktemp -d "${TMPDIR:-/tmp}/aerobliss.XXXXXXXX")
trap 'rmdir "$mount"' EXIT
hdiutil attach -readonly -noautoopen -nobrowse -mountpoint "$mount" "$1"
trap 'hdiutil detach "$mount" && rmdir "$mount"' EXIT
codesign --verify --deep --strict "$mount/$2.app"
cmp LICENSE "$mount/$2.app/Contents/Resources/LICENSE"
test "$(readlink "$mount/Applications")" = /Applications
cmp art/Viewer.icns "$mount/.VolumeIcon.icns"
test -s "$mount/.background.tiff"
test -s "$mount/.DS_Store"
