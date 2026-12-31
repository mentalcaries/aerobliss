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

1. Open the DMG and drag **AeroBliss** onto **Applications**.
2. Eject the disk image. Open **Applications → AeroBliss**.
3. This beta has no Apple Developer ID signature or notarization. If macOS says it cannot verify the developer, proceed only if you trust the source. After the first launch attempt, macOS may offer **System Settings → Privacy & Security → Open Anyway** for AeroBliss. See [Apple’s instructions](https://support.apple.com/en-us/102445).

If macOS reports malware, damage or a revoked signature, stop and report it. Leave Gatekeeper enabled.

## Updating

Quit AeroBliss before replacing it in Applications. This beta imports viewing settings from the earlier Photo Viewer build on first launch. If you used that build as your default viewer, select the new app again in Settings. The installer never changes file associations.

## Testing the beta

Use copies of photos and videos in a disposable folder. Check folder navigation, zoom, playback and fullscreen. Rotate a JPEG, reopen it to verify the saved orientation, and try Undo. Move a copy to Trash and immediately undo it. Finally, change a viewing preference, quit and reopen the app to check that it stuck.
