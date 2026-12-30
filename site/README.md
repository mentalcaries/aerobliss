# AeroBliss download page

Static HTML, CSS and a small JavaScript gallery, with relative paths for GitHub Pages project sites. The opening photograph and download link work without JavaScript. No remote fonts or analytics. Run the following commands from the repository root using Python 3.9+.

## Local beta preview

```sh
python3 site/stage.py preview
python3 -m http.server 8765 --bind 127.0.0.1 --directory site/.preview
```

Open http://127.0.0.1:8765/. Staging verifies the DMG against `dist/SHA256SUMS.txt`, then copies both files into `.preview/downloads/` and verifies the copies. Re-stage after edits. Keep this folder local. The hash checks consistency, not publisher identity.

## GitHub Pages

The [live site](https://mentalcaries.github.io/aerobliss/) is deployed by `.github/workflows/pages.yml` on changes to `site/` on `main`. To redeploy, run **Deploy AeroBliss website** on `main` in Actions. The workflow runs `python3 site/stage.py pages` and uploads only `site/.pages/`. Never serve the repository root, `site/` or `.preview/` publicly. The staging commands recreate their output directory; stop on any error.

- **Before publication:** `python3 site/stage.py unpublished` builds the checked-in page with a link to GitHub Releases and no direct download links.
- **After publication:** attach `AeroBliss-0.1.0-beta.1.dmg` and `SHA256SUMS.txt` from `dist/` unchanged to a public release. Run `python3 site/stage.py release --tag v0.1.0-beta.1` using the actual tag (leading `v` optional). This reads both public assets over HTTPS and requires byte equality with `dist/` before linking the DMG. The checksum stays on GitHub Releases. No binaries are copied into `.pages/`. Check this build locally before publishing.
- **Enable the download on Pages:** after that verification, create `site/release.txt` with one line containing the exact tag, a space, and the 64-character SHA-256 digest from the verified local checksum. Run `python3 site/stage.py pages`, then commit that file to `main`. Each build verifies the public DMG against both the pinned digest and the public checksum. Failure stops deployment. Remove `site/release.txt` to return to the unpublished page.
- For a new version, update `VERSION` in `stage.py`, the version in `index.html`, and these examples. Recheck the release against the app’s Info.plist. Nothing here publishes a release or configures Pages.

## Assets

`assets/` contains metadata-stripped derivatives of `art/Viewer.png`, `art/castara.jpeg`, `art/pigeon-point.jpeg` and photo crops from the three app screenshots in `docs/screenshots/`. The demo uses the coastal video’s opening still. The AeroBliss name, icon and Tobago photographs are reserved for AeroBliss. See the repository README for the Unsplash screenshot credits and LICENSE for the MIT source terms.
