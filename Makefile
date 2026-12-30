BLOOD ?= $(HOME)/.blood/bin/blood
APP_NAME := Photo Viewer
APP := build/$(APP_NAME).app
EXECUTABLE := $(APP)/Contents/MacOS/$(APP_NAME)

.PHONY: all app sign-developer-id clean

all: app

app:
	mkdir -p "$(APP)/Contents/MacOS"
	mkdir -p "$(APP)/Contents/Resources"
	cp art/Viewer.icns "$(APP)/Contents/Resources/Viewer.icns"
	cp Info.plist "$(APP)/Contents/Info.plist"
	$(BLOOD) build -o "$(EXECUTABLE)"
	codesign --force --deep --sign - "$(APP)"

# Optional distribution signing: make sign-developer-id IDENTITY="Developer ID Application: ..."
sign-developer-id: app
	@test -n "$(IDENTITY)" || (echo 'Set IDENTITY to your Developer ID Application signing identity' >&2; exit 1)
	codesign --force --deep --options runtime --timestamp --sign "$(IDENTITY)" "$(APP)"

clean:
	rm -rf build
