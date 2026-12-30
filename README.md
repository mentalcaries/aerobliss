# Aero Bliss

Aero Bliss is a lightweight photo and video viewer for **macOS 15+ on Apple Silicon**. Open a photo from Finder and use the arrow keys to browse its folder. There’s no library to import or organize.

![Aero Bliss displaying a lakeside cabin in the mountains, with navigation and editing controls below the photo](docs/screenshots/photo.jpg)

The classic Windows picture viewers inspired the way you browse. The name pays tribute to Windows 7’s **Aero** interface and **Bliss**, the green hillside on the Windows XP desktop.

## Browsing a folder

Choose **Open With → Aero Bliss** in Finder, or press **⌘O** in the app. Files appear in natural filename order, so `Photo 2` comes before `Photo 10`. Reopen a file to refresh the folder after adding or removing items elsewhere.

The toolbar changes with the file. Previous, Play and Next stay in the same place. On photos, Play starts a slideshow that skips videos. Videos open paused on the first frame, with a timeline, volume and mute controls.

| Photo zoom | Video playback |
| :---: | :---: |
| [![A red fox with the zoom presets, slider and percentage field open](docs/screenshots/zoom.jpg)](docs/screenshots/zoom.jpg) | [![A coastal video playing with the timeline and volume controls visible](docs/screenshots/video.jpg)](docs/screenshots/video.jpg) |

**Supported files:** JPEG, PNG, HEIC/HEIF, animated GIF, TIFF, BMP, WebP, AVIF, MP4, MOV and M4V. Playback depends on the codecs available in macOS.

## Viewing and editing

- **Zoom.** Double-click to switch between fit and actual size. Click the magnifier to step through presets, Option-click to go back, or open the chevron to drag the slider or type a percentage.
- **Scaling.** Original keeps small photos at their native resolution. Smart Fit enlarges them up to 2× using Lanczos interpolation. Fill Window makes the whole photo as large as possible without cropping.
- **Rotation.** Turning a photo **saves the change to disk** when its orientation can be updated losslessly. By default, the whole photo stays visible after a turn. Choose **Restore previous zoom** to return to the detail you were inspecting.
- **Undo.** Press **⌘Z** to reverse the most recent rotation or move to Trash in the current session. Restoring a file requires its original path to be free. If macOS blocks access to Trash, use **Put Back** in Finder.

Open **Settings** with **⌘,** to change scaling, rotation, transitions and slideshow speed. macOS remembers your choices between launches. To make the app your default, move it to Applications and choose **Set Aero Bliss as Default…**. Only the image types you select are affected.

## Keyboard shortcuts

| Keys | Action |
| --- | --- |
| ← / → · ↑ / ↓ | Previous / next · first / last |
| Space | Toggle slideshow or video playback |
| ⌘+ / ⌘− | Step through zoom presets |
| ⌘0 / ⌘1 | Preferred fit / actual size |
| ⌘R / ⇧⌘R | Rotate right / left and save |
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
open "build/Aero Bliss.app"
```

The Makefile uses `~/.blood/bin/blood` by default. The local build is ad-hoc signed. Public distribution requires Developer ID signing and notarization.

Run `blood check`, `blood lint` and `blood test --engine native` in a logged-in macOS session. With FFmpeg installed, `make sample` creates a short video for testing playback.

<sub>Screenshot photography from Unsplash: [alpine lake](https://images.unsplash.com/photo-1470770841072-f978cf4d019e), [red fox](https://images.unsplash.com/photo-1474511320723-9a56873867b5) and [coast](https://images.unsplash.com/photo-1505142468610-359e7d316be0). The video preview pans across the coastal photograph.</sub>
