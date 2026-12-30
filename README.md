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
| ⌘+ / ⌘− | Zoom in / out |
| ⌘0 / ⌘1 | Fit / view decoded pixels at actual size |
| Double-click | Toggle fit and actual size |
| Magnifying glass | Open the zoom slider |
| ⌘R / ⇧⌘R | Rotate right / left and **save the change to disk** |
| ⌘Delete | Move the current file to the Mac Trash |
| ⌘Z | Undo the latest move to Trash or saved rotation in this session |
| Space | Toggle video playback or photo slideshow |
| F5 | Toggle slideshow |
| ⌃⌘F | Full screen |
| Escape | Stop slideshow and exit full screen |
| ⌘, | Open viewing settings and default app options |

Small images enlarge to fit by default. Uncheck **Enlarge small photos to fit**
to keep them at actual size. Use the center play button for a photo slideshow.
Photos dissolve over 150 ms. Rapid browsing, Reduce Motion, and turning off
crossfades skip the animation. If you press Trash, Rotate or Undo during a
dissolve, the first press finishes revealing the selected file. Press again
to apply the command.

## Default photo viewer

Keep the app in a stable location such as Applications before choosing it as
the default. Open **Photo Viewer → Settings → Set as Default Photo Viewer…**
and select the image types you want. macOS may ask for confirmation. Video
associations are left alone. To switch back, select a file in Finder, choose
**Get Info → Open with**, choose another app and click **Change All**.

The folder list is a snapshot. Reopen a file to pick up external changes.
The slideshow skips videos. Supported extensions are in `folder.blood`;
actual playback depends on macOS codecs. Still previews are limited to
3,840 pixels on the longest side. Rotation uses ImageIO orientation metadata
and declines formats it cannot update losslessly. Avoid simultaneous edits
in other apps. Undo is session-only. A trashed file must still be present and
its original path must be free to restore it.
If macOS restricts access to the trashed item, use **Put Back** in Finder.

## Verification

Run `~/.blood/bin/blood check`, `~/.blood/bin/blood lint`, and
`~/.blood/bin/blood test --engine native` in a logged-in macOS session.
The tests exercise AppKit keyboard dispatch, file ordering and filtering,
orientation composition, replacement and stale-write rejection.
