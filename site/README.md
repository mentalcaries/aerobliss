# AeroBliss website

[aerobliss.nauthstar.com](https://aerobliss.nauthstar.com/) is served by Cloudflare Workers Static Assets. The existing **Workers Builds: aerobliss** integration deploys `main`. Keep `site/` as the assets directory and serve its contents at `/`. No framework, package install, build command or Python script is required. The legacy GitHub Pages workflow should stay disabled.

Only `index.html`, `404.html`, `style.css`, `viewer.js` and the images in `assets/` are public site content. `.assetsignore` excludes documentation and local working files from Wrangler. Never upload the repository root, source photos, `.preview/`, `.pages/`, `.work/` or installers. For a local check, open `index.html` or serve a clean copy of the public files on loopback.

## Releases

The **Download for Mac** button links to `AeroBliss-0.1.0-beta.4.dmg` on the [Beta 4 release](https://github.com/mentalcaries/aerobliss/releases/tag/v0.1.0-beta.4). GitHub hosts the DMG and `SHA256SUMS.txt`. The installation link uses the same tag.

Before publishing the Beta 4 page, confirm Apple accepted the notarization submission for the release build and verify the signed, notarized download.

For the next release, check the public assets signed out and compare the DMG with the maintainer's checksum. Update all three tagged links, the version and installation guidance in `index.html`. Test the gallery, keyboard navigation and download at desktop and phone widths. After pushing, verify the Cloudflare build and the live page, including the linked DMG.

## Assets

The footer loads the [monochrome NauthStar logo](https://nauthstar.com/assets/logo-mono.svg) directly from nauthstar.com. The NauthStar Studios name, logo and visual identity are reserved by NauthStar Studios and excluded from the MIT source license.

The icon and edited Paramin, Castara and Pigeon Point photographs are reserved for AeroBliss. The other photographs are cropped from the app screenshots; see the repository README for credits. The interactive viewer demonstrates the Modern layout. Zoom and rotation affect the current preview only.
