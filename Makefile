BLOOD ?= $(HOME)/.blood/bin/blood
APP_NAME := AeroBliss
VERSION := $(shell plutil -extract AeroBlissVersion raw Info.plist)
DMG := $(APP_NAME)-$(VERSION).dmg
# Blood rejects symlinks anywhere in the package, including a Python venv.
DMG_TOOLS := $(HOME)/Library/Caches/AeroBliss/dmg-tools
APP := build/$(APP_NAME).app
EXECUTABLE := $(APP)/Contents/MacOS/$(APP_NAME)

NOTARY_PROFILE ?= AeroBliss-Notary
SIGNED := dist/signed

.PHONY: all app release sample sign-developer-id signed-dmg notarize finalize clean

all: app

app:
	mkdir -p "$(APP)/Contents/MacOS"
	mkdir -p "$(APP)/Contents/Resources"
	cp art/Viewer.icns "$(APP)/Contents/Resources/Viewer.icns"
	cp art/castara.jpeg art/pigeon-point.jpeg art/paramin-*-view.jpeg art/*-welcome.jpg "$(APP)/Contents/Resources/"
	cp art/classic-preview.jpg art/modern-preview.jpg "$(APP)/Contents/Resources/"
	cp LICENSE "$(APP)/Contents/Resources/LICENSE"
	plutil -replace CFBundleIdentifier -string com.mentalcaries.aerobliss.dev -o "$(APP)/Contents/Info.plist" Info.plist
	plutil -replace CFBundleDisplayName -string "AeroBliss Dev" "$(APP)/Contents/Info.plist"
	plutil -replace CFBundleDocumentTypes.0.LSHandlerRank -string None "$(APP)/Contents/Info.plist"
	plutil -replace CFBundleDocumentTypes.1.LSHandlerRank -string None "$(APP)/Contents/Info.plist"
	$(BLOOD) build -o "$(EXECUTABLE)"
	codesign --force --deep --sign - "$(APP)"

# Write Finder metadata offline, without scripting Finder or changing its settings.
$(DMG_TOOLS)/.installed: packaging/requirements.txt
	python3 -m venv "$(DMG_TOOLS)"
	"$(DMG_TOOLS)/bin/python" -m pip install -r $<
	touch "$@"

release: app $(DMG_TOOLS)/.installed
	test -n "$(VERSION)"
	codesign --verify --deep --strict "$(APP)"
	mkdir -p dist
	@set -eu; stage=$$(mktemp -d "$${TMPDIR:-/tmp}/aerobliss-release.XXXXXXXX"); \
	trap 'rm -rf "$$stage"' EXIT; \
	bundle="$$stage/$(APP_NAME).app"; \
	ditto "$(APP)" "$$bundle"; \
	cp Info.plist "$$bundle/Contents/Info.plist"; \
	codesign --force --deep --sign - "$$bundle"; \
	"$(DMG_TOOLS)/bin/dmgbuild" -s packaging/dmg.py -D app="$$bundle" "$(APP_NAME)" "dist/$(DMG)"
	hdiutil verify "dist/$(DMG)"
	sh packaging/verify.sh "dist/$(DMG)" "$(APP_NAME)"
	cd dist && shasum -a 256 "$(DMG)" > SHA256SUMS.txt

# Optional local playback fixture. FFmpeg is not needed by the app.
sample:
	mkdir -p build/samples
	# Crop inside the icon frame and oversample for smooth subpixel motion.
	ffmpeg -hide_banner -loglevel error -y -i art/Viewer.png \
		-f lavfi -i "anoisesrc=color=pink:amplitude=0.28:seed=73:duration=12" \
		-vf "crop=684:608:170:192,format=yuv444p,scale=5760:-1:flags=bicubic, \
			zoompan=z='1+0.15*(1-cos(PI*on/359))':x='iw-iw/zoom':y='ih-ih/zoom':d=360:s=1280x1138:fps=30, \
			crop=1280:720:0:'150*(1-cos(PI*n/359))',setsar=1" \
		-af "highpass=f=85,lowpass=f=1800,tremolo=f=0.22:d=0.55,afade=t=in:d=1,afade=t=out:st=10.5:d=1.5" \
		-c:v libx264 -crf 16 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart build/samples/3.mp4

# Build in an empty directory so stale local resources never get signed.
sign-developer-id:
	@test -n "$(IDENTITY)" || (echo 'Set IDENTITY to your Developer ID Application signing identity' >&2; exit 1)
	test -n "$(VERSION)"
	mkdir -p "$(SIGNED)"
	@set -eu; stage=$$(mktemp -d "$${TMPDIR:-/tmp}/aerobliss-sign.XXXXXXXX"); \
	trap 'rm -rf "$$stage"' EXIT; \
	bundle="$$stage/$(APP_NAME).app"; \
	$(MAKE) app APP="$$bundle"; \
	cp Info.plist "$$bundle/Contents/Info.plist"; \
	codesign --force --options runtime --timestamp --sign "$(IDENTITY)" "$$bundle"; \
	codesign --verify --deep --strict -R='anchor apple generic and certificate leaf[field.1.2.840.113635.100.6.1.13] exists' "$$bundle"; \
	rm -rf "$(SIGNED)/$(APP_NAME).app"; \
	mv "$$bundle" "$(SIGNED)/$(APP_NAME).app"

signed-dmg: sign-developer-id $(DMG_TOOLS)/.installed
	test ! -e "$(SIGNED)/$(DMG)"
	"$(DMG_TOOLS)/bin/dmgbuild" -s packaging/dmg.py -D app="$(SIGNED)/$(APP_NAME).app" "$(APP_NAME)" "$(SIGNED)/$(DMG)"
	codesign --timestamp --sign "$(IDENTITY)" "$(SIGNED)/$(DMG)"
	codesign --verify --strict "$(SIGNED)/$(DMG)"
	hdiutil verify "$(SIGNED)/$(DMG)"
	sh packaging/verify.sh "$(SIGNED)/$(DMG)" "$(APP_NAME)"

notarize: signed-dmg
	xcrun notarytool submit "$(SIGNED)/$(DMG)" --keychain-profile "$(NOTARY_PROFILE)" --wait
	$(MAKE) finalize

# Resume after an interrupted wait without rebuilding the submitted image.
finalize:
	xcrun stapler staple "$(SIGNED)/$(DMG)"
	xcrun stapler validate "$(SIGNED)/$(DMG)"
	codesign --verify --strict "$(SIGNED)/$(DMG)"
	spctl --assess --type open --context context:primary-signature -vv "$(SIGNED)/$(DMG)"
	hdiutil verify "$(SIGNED)/$(DMG)"
	sh packaging/verify.sh "$(SIGNED)/$(DMG)" "$(APP_NAME)" notarized
	cd "$(SIGNED)" && shasum -a 256 "$(DMG)" > SHA256SUMS.txt

clean:
	rm -rf build
