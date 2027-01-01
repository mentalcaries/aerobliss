# <img src="art/Viewer.png" width="64" height="64" align="middle" alt=""> AeroBliss

AeroBliss is a lightweight photo and video viewer for **macOS 15+ on Apple Silicon**. Open a photo from Finder and use the arrow keys to browse its folder. There’s no library to import or organize.

![AeroBliss displaying a lakeside cabin in the mountains, with navigation and editing controls below the photo](docs/screenshots/photo.jpg)

The classic Windows picture viewers inspired the way you browse. The name pays tribute to Windows 7’s **Aero** interface and **Bliss**, the green hillside on the Windows XP desktop.

## Installing the beta

Open [AeroBliss-0.1.0-beta.5.dmg](https://github.com/mentalcaries/aerobliss/releases/download/v0.1.0-beta.5/AeroBliss-0.1.0-beta.5.dmg), double-click **AeroBliss** and choose **Install AeroBliss**. The installed copy opens and ejects the installer. You can also drag the app to **Applications** in Finder.

Beta 5 is signed with Developer ID and notarized by Apple. See the [installation guide](docs/installation.md) for verification and update instructions.

## Browsing a folder

Choose **Open With → AeroBliss** in Finder, or press **⌘O** in the app. AeroBliss uses Finder’s saved folder order when available, then the defaults for the view. It recognizes Name, Kind, Size, Date Modified, Date Created and Date Added. If the order is unclear, it uses natural filename order (`Photo 2` before `Photo 10`).

Finder can take time to save changes. Grouped views, manually placed icons and different windows showing the same folder can differ from AeroBliss. Reopen a file to refresh the folder order. AeroBliss reads saved settings locally without asking for control of Finder.

Swipe horizontally with two fingers over the viewer to browse one file at a time. With natural scrolling enabled, swipe left for the next file and right for the previous one. Pinch to zoom. When a photo extends beyond the window, move two fingers slowly to pan, or start with a quick horizontal flick to change files.

The toolbar changes with the file. Previous, Play and Next stay in the same place. On photos, Play starts a slideshow that skips videos. Videos open paused on the first frame, with a timeline, volume and mute controls.

| Photo zoom | Video playback |
| :---: | :---: |
| [![A red fox with the zoom presets, slider and percentage field open](docs/screenshots/zoom.jpg)](docs/screenshots/zoom.jpg) | [![A coastal video playing with the timeline and volume controls visible](docs/screenshots/video.jpg)](docs/screenshots/video.jpg) |

**Supported files:** JPEG, PNG, HEIC/HEIF, animated GIF, TIFF, BMP, WebP, AVIF, MP4, MOV and M4V. Playback depends on the codecs available in macOS.

**Camera RAW (read-only):** CR2, CR3, NEF, NRW, ARW, RAF, ORF, RW2 and DNG, including compatible Apple ProRAW files. Camera model and compression support depend on macOS. AeroBliss tries the embedded preview first, then renders in the background. Color or cropping may change as the preview updates. Detail rendering is capped at 6,144 pixels on the long edge. If rendering fails, an embedded preview may still be available. Rotate and Move to Trash are disabled for RAW files.

In the default viewer panel, choose **Camera RAW** to change RAW associations separately. **Set All** applies only to the formats on the current page.

## Viewing and editing

- **Zoom.** Double-click to switch between fit and actual size. Click the magnifier to step through presets, Option-click to go back, or open the chevron to drag the slider or type a percentage.
- **Scaling.** Original keeps small photos at their native resolution. Smart Fit enlarges them up to 2× using Lanczos interpolation. Fill Window makes the whole photo as large as possible without cropping.
- **External editing.** Click the pencil or press **⌘E** to open the original photo in Preview. Save and return to AeroBliss to see the changes. RAW support in Preview varies by camera. For videos, **⌘E** opens QuickTime Player. This leaves your default apps unchanged.
- **Rotation.** The preview turns immediately. AeroBliss saves the final orientation in the background after a 750 ms pause or when you leave the photo. Four quick quarter-turns cancel out without writing. Quit waits for pending saves. If the file has changed elsewhere, AeroBliss won’t overwrite it. By default, the whole photo stays visible after a turn. Choose **Restore previous zoom** to return to the detail you were inspecting.
- **Undo.** Press **⌘Z** to reverse the most recent rotation or move to Trash in the current session. Restoring a file requires its original path to be free. If macOS blocks access to Trash, use **Put Back** in Finder.

The first time you launch AeroBliss without a file, choose **Not Now** to start browsing immediately, or **Set as Default Viewer…** to review your current image apps. Change one format at a time or choose **Set All** for the remaining formats. macOS may ask for confirmation per format. Choosing Keep stops the remaining requests and leaves earlier approvals in place. Video associations stay untouched. Opening a file directly skips the welcome screen.

Drop a photo or video into the empty window or press **⌘O**. The welcome screen cycles through Pigeon Point, Paramin Hills, Castara and Paramin Sunset every 15 seconds. The empty viewer continues every 20 seconds. Reduce Motion keeps the photograph still.

The viewer remembers its window size and position. Switching files keeps the window in place. Open **Settings** (⌘,) → **General** and click either **Appearance** preview. Changes take effect immediately and are saved automatically. You can keep Settings open while browsing.

- **Modern** (default) extends photos behind a translucent 24-point title bar with the filename centred above the image. The title bar, window buttons and floating controls hide together after three seconds of inactivity or when the pointer leaves the viewer. Move the pointer over the viewer to bring them back, or uncheck **Automatically hide viewing controls** to keep them visible.
- **Classic** shows the filename and folder position in the native title bar. Photos use the system window background, white in Light Mode. Controls stay visible below photos and videos. Switching back to Modern restores its auto-hide preference.

**General** also controls automatic update checks. **Viewing** covers scaling, rotation, navigation, transitions and slideshow speed. **Defaults** lets you choose standard image and camera RAW associations separately. Changing a default requires an explicit request and may prompt for macOS approval.

## Keyboard shortcuts

| Keys | Action |
| --- | --- |
| ← / → · ↑ / ↓ | Previous / next · first / last |
| Space | Toggle slideshow or video playback |
| ⌘+ / ⌘− | Step through zoom presets |
| ⌘0 / ⌘1 | Preferred fit / actual size |
| ⌘R / ⌘L | Rotate right / left and save |
| ⌘E | Open in Preview or QuickTime Player |
| ⇧⌘R | Show in Finder |
| ⌘Delete / ⌘Z | Move to Trash / undo |
| ⌃⌘F / Esc | Toggle full screen / stop slideshow and exit full screen |

## How it works

The app is written in [Blood](https://github.com/anomalyco/blood) and calls native macOS frameworks directly. **AppKit** provides the window, toolbar and zoomable view. **ImageIO** decodes photos and updates orientation metadata. **Core Image** handles Smart Fit, and **AVFoundation** and **AVKit** handle video playback.

To keep browsing responsive, the viewer prepares neighboring photos in the background and keeps a bounded cache. Still previews start at up to 3,840 pixels on the long edge. Zooming requests more detail from the original, up to 8,192 pixels.

The current frame stays visible until the next one is ready. **Core Animation** handles crossfades and rotation. Rapid navigation skips crossfades, and macOS Reduce Motion disables both effects.

## Build locally

Install Blood **0.0.26** and the Xcode Command Line Tools, then run:

```sh
make app
open build/AeroBliss.app
```

`make app` builds **AeroBliss Dev** (`com.mentalcaries.aerobliss.dev`) with separate preferences and no automatic file-handler ranking. The development copy can be opened directly for testing.

The Makefile uses `~/.blood/bin/blood` by default. `make release` produces a local ad-hoc DMG and checksum in `dist/`. Packaging needs Python 3 with `venv` and `pip`. The first run downloads the pinned packaging tools from PyPI into `~/Library/Caches/AeroBliss/`.

For distribution, use a clean checkout, a Developer ID Application signing identity and a `notarytool` Keychain profile. Run `make notarize IDENTITY="<certificate SHA-1>" NOTARY_PROFILE="AeroBliss-Notary"`. This signs the app and DMG, submits the DMG to Apple, attaches the ticket and checks Gatekeeper before writing `dist/signed/SHA256SUMS.txt`. If the wait is interrupted, check the submission with `xcrun notarytool info <id> --keychain-profile AeroBliss-Notary` and run `make finalize` after acceptance. Keep the original submitted DMG. Publish only the finalized DMG and matching checksum from `dist/signed/`.

Run `blood check`, `blood lint` and `blood test --engine native` in a logged-in macOS session. With FFmpeg installed, `make sample` creates a short video for testing playback.

## Privacy and license

AeroBliss processes files locally, with no accounts or analytics. By default it checks GitHub Releases after launch, at most once every 24 hours. Turn off **Automatically check for updates** in Settings or use **AeroBliss → Check for Updates…** at any time. Downloads open in your browser. See [security and privacy](SECURITY.md) for details and how to report a vulnerability.

Source code © 2026 [mentalcaries](https://github.com/mentalcaries), released under the [MIT License](LICENSE). The AeroBliss name, icon and photographs of Pigeon Point, Castara and Paramin are reserved separately.

The [NauthStar Studios](https://nauthstar.com) name, logo and visual identity are proprietary assets of NauthStar Studios and are excluded from the MIT License. All rights reserved.

<sub>Screenshot photography from Unsplash: [alpine lake](https://images.unsplash.com/photo-1470770841072-f978cf4d019e), [red fox](https://images.unsplash.com/photo-1474511320723-9a56873867b5) and [coast](https://images.unsplash.com/photo-1505142468610-359e7d316be0). The video preview pans across the coastal photograph.</sub>
