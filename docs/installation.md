# Installing AeroBliss

AeroBliss runs on Apple Silicon Macs with macOS 15 Sequoia or later. The DMG contains the app and a shortcut to Applications.

## Check the download

Use a copy supplied directly by the maintainer or a published asset from [GitHub Releases](https://github.com/mentalcaries/aerobliss/releases). The **Source code** archives are for building the app yourself.

To verify a download in your Downloads folder, open Terminal and run:

```sh
shasum -a 256 ~/Downloads/AeroBliss-0.1.0-beta.3.dmg
```

Compare the result with the maintainer’s `SHA256SUMS.txt`. A match confirms the file matches that checksum. It can’t verify the publisher if both files came from an untrusted source. Stop if the values differ.

## Install and open

1. Open the downloaded DMG.
2. Double-click **AeroBliss**. If the installer can verify the DMG in Downloads, you can check the box to move that file to the Trash after installation. Leave it unchecked to keep the download.
3. Choose **Install AeroBliss**. The app opens from Applications and ejects the disk image. Setting a default viewer is optional.

If the installer doesn’t appear or the copy fails, drag **AeroBliss** onto **Applications** in Finder. Open the installed copy to see available cleanup options. If the image stays mounted, eject it in Finder.

Beta 3 is signed with Developer ID and notarized by Apple. macOS may ask you to confirm opening an app downloaded from the internet. If macOS cannot verify the developer, stop and check that you downloaded the official Beta 3 DMG. See [Apple’s guidance](https://support.apple.com/en-us/102445).

If macOS reports malware, damage or a revoked signature, stop and report it. Leave Gatekeeper enabled.

## Updating

By default, AeroBliss checks GitHub when you launch it, at most once per day. Beta builds offer newer betas and stable releases; stable builds offer stable releases only. **Remind Me Later** waits for a future check. **Skip This Version** hides the current offer during automatic checks. **AeroBliss → Check for Updates…** checks immediately, including skipped versions, even if automatic checking is disabled in Settings.

Choose **Download Update** to open the installer link in your browser, or **View Release Notes** for the release page and checksum.

Quit AeroBliss first. Open the new DMG, double-click **AeroBliss** and choose **Replace AeroBliss**. The installer keeps your preferences and moves the previous app to the Trash after launching its replacement. For a manual update, drag the app to Applications and choose **Replace** in Finder. To change image or RAW associations, open **Settings → Defaults**.

## Testing the beta

Use copies of photos and videos in a disposable folder. Check folder navigation, zoom, playback and fullscreen. Rotate a JPEG, reopen it to verify the saved orientation, and try Undo. Move a copy to Trash and immediately undo it. Finally, change a viewing preference, quit and reopen the app to check that it stuck.
