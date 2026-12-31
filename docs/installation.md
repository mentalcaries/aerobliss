# Installing AeroBliss

The first beta runs on Apple Silicon Macs with macOS 15 Sequoia or later. The DMG contains a standalone app.

## Check the download

Use a copy supplied directly by the maintainer or a published asset from [GitHub Releases](https://github.com/mentalcaries/aerobliss/releases). The **Source code** archives are for building the app yourself.

To verify a download in your Downloads folder, open Terminal and run:

```sh
shasum -a 256 ~/Downloads/AeroBliss-0.1.0-beta.1.dmg
```

Compare the result with the maintainer’s `SHA256SUMS.txt`. A match confirms the file matches that checksum. It can’t verify the publisher if both files came from an untrusted source. Stop if the values differ.

## Install and open

1. Open the DMG and double-click **AeroBliss** inside it.
2. Review the cleanup checkbox, which is checked by default. Uncheck it to keep the disk image mounted and the download in place. Choose **Install AeroBliss** to copy the app to Applications and launch it. **Run Without Installing** opens the viewer directly from the disk image without cleanup.
3. You can also drag **AeroBliss** onto **Applications** in Finder. Open the installed copy while the disk image is mounted to see available cleanup options.

Automatic cleanup requires a matching mounted installer. When AeroBliss can verify the original `AeroBliss…dmg` in Downloads, it can eject the disk image and move that file to the Trash. Otherwise you may see only the eject option or no prompt. If the installer stays mounted, eject it in Finder.

This beta has no Apple Developer ID signature or notarization. If macOS says it cannot verify the developer, proceed only if you trust the source. After the first launch attempt, macOS may offer **System Settings → Privacy & Security → Open Anyway** for AeroBliss. See [Apple’s instructions](https://support.apple.com/en-us/102445).

If macOS reports malware, damage or a revoked signature, stop and report it. Leave Gatekeeper enabled.

## Updating

By default, AeroBliss checks GitHub when you launch it, at most once per day. Beta builds offer newer betas and stable releases; stable builds offer stable releases only. **Remind Me Later** waits for a future check. **Skip This Version** hides the current offer during automatic checks. **AeroBliss → Check for Updates…** checks immediately, including skipped versions, even if automatic checking is disabled in Settings.

Choose **Download Update** to open the installer link in your browser, or **View Release Notes** for the release page and checksum.

Quit the installed copy first. Open the new DMG, double-click AeroBliss and choose **Replace AeroBliss**. The installer keeps your preferences and moves the previous app to the Trash after launching its replacement. This beta imports viewing settings from the earlier Photo Viewer build on first launch. If you used that build as your default viewer, select the new app again in Settings. The installer never changes file associations.

## Testing the beta

Use copies of photos and videos in a disposable folder. Check folder navigation, zoom, playback and fullscreen. Rotate a JPEG, reopen it to verify the saved orientation, and try Undo. Move a copy to Trash and immediately undo it. Finally, change a viewing preference, quit and reopen the app to check that it stuck.
