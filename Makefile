BLOOD ?= $(HOME)/.blood/bin/blood
APP_NAME := Photo Viewer
APP := build/$(APP_NAME).app
EXECUTABLE := $(APP)/Contents/MacOS/$(APP_NAME)

.PHONY: all app sample sign-developer-id clean

all: app

app:
	mkdir -p "$(APP)/Contents/MacOS"
	mkdir -p "$(APP)/Contents/Resources"
	cp art/Viewer.icns "$(APP)/Contents/Resources/Viewer.icns"
	cp Info.plist "$(APP)/Contents/Info.plist"
	$(BLOOD) build -o "$(EXECUTABLE)"
	codesign --force --deep --sign - "$(APP)"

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

# Optional distribution signing: make sign-developer-id IDENTITY="Developer ID Application: ..."
sign-developer-id: app
	@test -n "$(IDENTITY)" || (echo 'Set IDENTITY to your Developer ID Application signing identity' >&2; exit 1)
	codesign --force --deep --options runtime --timestamp --sign "$(IDENTITY)" "$(APP)"

clean:
	rm -rf build
