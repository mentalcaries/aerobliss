"""Prepare static files without changing the default, unpublished page."""
import argparse
import hashlib
from pathlib import Path
import re
import shutil
from urllib.request import urlopen


ROOT = Path(__file__).resolve().parent
DIST = ROOT.parent / "dist"
VERSION = "0.1.0-beta.1"
DMG = f"AeroBliss-{VERSION}.dmg"
SUMS = "SHA256SUMS.txt"
RELEASES = "https://github.com/mentalcaries/aerobliss/releases"


def replace_once(html, before, after):
    if html.count(before) != 1:
        raise SystemExit(f"Expected one occurrence of {before!r} in index.html")
    return html.replace(before, after)


def validate_tag(tag):
    if not re.fullmatch(r"v?" + re.escape(VERSION), tag or ""):
        raise SystemExit(f"Supply the published tag {VERSION} or v{VERSION}")


def stage(mode, tag):
    output = ROOT / (".preview" if mode == "preview" else ".pages")
    if output.exists():
        shutil.rmtree(output)
    html = (ROOT / "index.html").read_text(encoding="utf-8")
    pin = ROOT / "release.txt"
    if mode == "pages" and not pin.exists():
        mode = "unpublished"
    if mode != "unpublished":
        prefix = "downloads/"
        if mode == "pages":
            tag, expected = pin.read_text(encoding="ascii").split()
            validate_tag(tag)
            prefix = f"{RELEASES}/download/{tag}/"
            with urlopen(prefix + DMG, timeout=30) as response:
                dmg = response.read()
            with urlopen(prefix + SUMS, timeout=30) as response:
                checksum = response.read()
            if hashlib.sha256(dmg).hexdigest() != expected:
                raise SystemExit("Public DMG differs from release.txt")
        else:
            dmg = (DIST / DMG).read_bytes()
            checksum = (DIST / SUMS).read_bytes()
            files = {DMG: dmg, SUMS: checksum}
            if mode == "release":
                validate_tag(tag)
                prefix = f"{RELEASES}/download/{tag}/"
                for name, data in files.items():
                    with urlopen(prefix + name, timeout=30) as response:
                        if response.read(len(data) + 1) != data:
                            raise SystemExit(f"GitHub asset differs from dist: {name}")
        digest = hashlib.sha256(dmg).hexdigest()
        if checksum.decode().strip() != f"{digest}  {DMG}":
            raise SystemExit("DMG and SHA256SUMS.txt disagree")
        html = replace_once(
            html,
            f'href="{RELEASES}"><svg aria-hidden="true"><use href="#arrow"/></svg>Check GitHub Releases',
            f'href="{prefix}{DMG}" download><svg aria-hidden="true"><use href="#download"/></svg>Download for Mac',
        )
        html = replace_once(
            html, f"Beta {VERSION} · No public download yet",
            f"{VERSION} · {len(dmg) / 1_000_000:.1f} MB",
        )
        if mode == "preview":
            (output / "downloads").mkdir(parents=True)
            for name, data in files.items():
                path = output / "downloads" / name
                path.write_bytes(data)
                if path.read_bytes() != data:
                    raise SystemExit(f"Copy failed: {name}")
    (output / "assets").mkdir(parents=True)
    for name in ("icon.png", "castara.webp", "coast.webp", "lake.webp", "fox.webp", "pigeon.webp"):
        shutil.copyfile(ROOT / "assets" / name, output / "assets" / name)
    shutil.copyfile(ROOT / "style.css", output / "style.css")
    shutil.copyfile(ROOT / "viewer.js", output / "viewer.js")
    (output / "index.html").write_text(html, encoding="utf-8")
    (output / ".nojekyll").touch()
    print(output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("preview", "unpublished", "release", "pages"))
    parser.add_argument("--tag")
    args = parser.parse_args()
    stage(args.mode, args.tag)
