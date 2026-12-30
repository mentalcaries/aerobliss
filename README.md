# Photo Viewer

A single-window macOS viewer written in Blood 0.0.26. It calls AppKit,
ImageIO, Core Animation and AVKit directly. Target: Apple Silicon, macOS 15+.

## Local build

Install [Blood](https://github.com/anomalyco/blood) and the Xcode Command Line
Tools, then run `make app`. The Makefile uses `~/.blood/bin/blood` by default.
Open `build/Photo Viewer.app`, or use Finder’s **Open With** on a photo or video.
The local build is ad-hoc signed. Public distribution requires a Developer ID
signature, notarization and stapling.

## Controls

| Key | Action |
| --- | --- |
| ⌘O | Open a file |
| ← / → | Previous / next in filename order |
| ↑ / ↓ | First / last |
| ⌘+ / ⌘− | Next / previous zoom preset |
| ⌘0 / ⌘1 | Return to preferred scaling / view at actual size |
| Double-click | Toggle fit and actual size |
| Magnifying glass | Next zoom preset; Option-click for the previous preset |
| Chevron beside the magnifying glass | Zoom presets, continuous slider and editable percentage |
| ⌘R / ⇧⌘R | Rotate right / left and **save the change to disk** |
| ⌘Delete | Move the current file to the Mac Trash |
| ⌘Z | Undo the latest move to Trash or saved rotation in this session |
| Space or Play button | Play, pause or replay the video; toggle slideshow for photos |
| Click the video | Toggle playback |
| F5 | Toggle slideshow |
| ⌃⌘F | Full screen |
| Escape | Stop slideshow and exit full screen |
| ⌘, | Open viewing settings and default app options |

Videos open paused. The timeline appears to the left of Previous, Play and
Next, with volume and full screen on the right. Click the speaker to mute or
unmute. The three navigation controls stay centered as you browse.

Choose a scaling mode in **Photo Viewer → Settings**:

- **Original** (default) shrinks large photos to fit and leaves small ones at
  one source pixel per display pixel. Double-click a small photo to enlarge
  it temporarily, and double-click again to return to actual size.
- **Smart Fit** enlarges up to 2× using a cached, background Lanczos pass on
  still photos. This interpolates existing pixels without altering the file.
- **Fill Window** scales proportionally to the largest size that fits without cropping.

Animated GIFs use native playback and scaling. Manual zoom works in every mode.
From 100%, click through 150%, 200%, 300%, and 400%, then back to your
preferred fit. Smaller steps are available below 100%. For a precise zoom,
type a whole percentage from 1 to 6400 in the popover and press Return.
Navigating to a new photo restores your preferred fit.

Photos and videos dissolve over 150 ms. Leaving a video pauses it immediately.
Its last frame stays visible until the next photo or video is ready.
Rapid browsing, Reduce Motion, and turning off
crossfades skip the animation. If you press Trash, Rotate or Undo during a
dissolve, the first press finishes revealing the selected file. Press again
to apply the command.

Saved rotations take 240 ms, plus up to 100 ms each to zoom out and back in.
In Settings, **Fit after rotation** (default) leaves the whole photo visible
if either orientation would be cropped. **Restore previous zoom** keeps your
magnification and centers the same detail as far as the photo edges allow.
Both keep a manual zoom that fits in both orientations. Fit mode automatically
adapts to the new orientation. Additional turns continue from the current angle. Undo turns
back one step. Turn off **Animate photo rotation** in Settings for immediate
updates. Reduce Motion also disables this animation.

## Default photo viewer

Keep the app in a stable location such as Applications before choosing it as
the default. Open **Photo Viewer → Settings → Set as Default Photo Viewer…**
and select the image types you want. macOS may ask for confirmation. Video
associations are left alone. To switch back, select a file in Finder, choose
**Get Info → Open with**, choose another app and click **Change All**.

The folder list is a snapshot. Reopen a file to pick up external changes.
The slideshow skips videos. Supported extensions are in `folder.blood`;
actual playback depends on macOS codecs. Still previews start at up to
3,840 pixels on the longest side. Zooming beyond that requests additional
detail from the original, capped at 8,192 pixels to bound memory use.
Rotation uses ImageIO orientation metadata
and declines formats it cannot update losslessly. Avoid simultaneous edits
in other apps. Undo is session-only. A trashed file must still be present and
its original path must be free to restore it.
If macOS restricts access to the trashed item, use **Put Back** in Finder.

## Verification

Run `~/.blood/bin/blood check`, `~/.blood/bin/blood lint`, and
`~/.blood/bin/blood test --engine native` in a logged-in macOS session.
The tests exercise AppKit keyboard dispatch, file ordering and filtering,
orientation composition, replacement and stale-write rejection.

With FFmpeg installed, `make sample` creates a twelve-second H.264 pan across
the landscape artwork with ambient noise at `build/samples/3.mp4` for checking
playback, seeking, volume, and replay.
