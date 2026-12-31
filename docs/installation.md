# Installing AeroBliss

AeroBliss runs on Apple Silicon Macs with macOS 15 Sequoia or later. The DMG contains the app and a shortcut to Applications.

## Check the download

Use a copy supplied directly by the maintainer or a published asset from [GitHub Releases](https://github.com/mentalcaries/aerobliss/releases). The **Source code** archives are for building the app yourself.

To verify a download in your Downloads folder, open Terminal and run:

```sh
shasum -a 256 ~/Downloads/AeroBliss-0.1.0-beta.2.dmg
```

Compare the result with the maintainer’s `SHA256SUMS.txt`. A match confirms the file matches that checksum. It can’t verify the publisher if both files came from an untrusted source. Stop if the values differ.

## Install and open

1. Open the downloaded DMG.
2. Drag **AeroBliss** onto the **Applications** folder in the same window. Wait for Finder to finish copying.
3. Eject **AeroBliss** in the Finder sidebar. You can now delete the DMG from Downloads.
4. Open **AeroBliss** from **Applications**. On a new Mac, launch the app directly to see the welcome screen. Setting a default viewer is optional.

This beta has no Apple Developer ID signature or notarization. If macOS says it cannot verify the developer, proceed only if you trust the source. After the first launch attempt, macOS may offer **System Settings → Privacy & Security → Open Anyway** for AeroBliss. See [Apple’s instructions](https://support.apple.com/en-us/102445).

If macOS reports malware, damage or a revoked signature, stop and report it. Leave Gatekeeper enabled.

## Updating

By default, AeroBliss checks GitHub when you launch it, at most once per day. Beta builds offer newer betas and stable releases; stable builds offer stable releases only. **Remind Me Later** waits for a future check. **Skip This Version** hides the current offer during automatic checks. **AeroBliss → Check for Updates…** checks immediately, including skipped versions, even if automatic checking is disabled in Settings.

Choose **Download Update** to open the installer link in your browser, or **View Release Notes** for the release page and checksum.

Quit AeroBliss first. Drag the new copy onto **Applications** and choose **Replace** when Finder asks. Eject the disk image and reopen AeroBliss from Applications. Your preferences are preserved. To change image or RAW associations, open **Settings → Defaults**.

## Testing the beta

Use copies of photos and videos in a disposable folder. Check folder navigation, zoom, playback and fullscreen. Rotate a JPEG, reopen it to verify the saved orientation, and try Undo. Move a copy to Trash and immediately undo it. Finally, change a viewing preference, quit and reopen the app to check that it stuck.
