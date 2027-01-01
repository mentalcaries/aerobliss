# AeroBliss security and privacy

The viewer reads the selected file and lists its folder to enable navigation. To follow Finder’s saved order, it reads Finder view preferences and may read `.DS_Store` in that folder and its parent. It never writes Finder settings. It prepares nearby previews in memory. Rotation writes to the original file, and Trash moves it to the macOS Trash. Use copies when testing the beta.

Viewing preferences are stored locally by macOS under `com.mentalcaries.aerobliss`. The beta sends no analytics and uploads no media. macOS or your storage provider may download files you open from cloud storage.

By default, AeroBliss checks the public GitHub Releases API over HTTPS after launch, at most once every 24 hours. GitHub receives your IP address and standard request headers. The app sends no filenames, photos or device identifiers. Disable **Automatically check for updates** in Settings to prevent future automatic checks. Manual checks remain available. No login item or background service is installed. Downloads and release notes open in your browser; installation requires your action.

Official downloads from Beta 3 onward are signed with Developer ID and notarized by Apple. Betas 1 and 2 used ad-hoc signatures. The installer checks the mounted image locally and may request Downloads access. Moving the installer download to the Trash is optional. See [installation and verification](docs/installation.md).

## Reporting a problem

Use [GitHub security advisories](https://github.com/mentalcaries/aerobliss/security/advisories) to submit a private report if **Report a vulnerability** is available. Otherwise, open an issue asking the maintainer for a private contact channel without including sensitive details. Never post personal photos, private paths or exploit details publicly.
