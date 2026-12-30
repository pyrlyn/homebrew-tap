#!/usr/bin/env python3
"""Refresh the tap formula from the latest public, stable RTOK release."""
import argparse
import hashlib
import json
import re
import urllib.request
from pathlib import Path

REPO = "pyrlyn/rtok"
URL = "https://github.com/" + REPO + "/releases/download/"
API = "https://api.github.com/repos/" + REPO + "/releases/latest"
VERSION = r"(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)"
DIGEST = r"[0-9a-f]{64}"
PLATFORMS = ("macosArm64", "linuxX64")


def fetch(url):
    request = urllib.request.Request(url, headers={"User-Agent": "pyrlyn-homebrew-tap"})
    with urllib.request.urlopen(request, timeout=60) as response:
        return response.read()


def release_info(release, fetch_asset):
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch("v" + VERSION, tag):
        raise ValueError("Expected a stable published release")
    expected = {f"rtok-{tag}-{p}.tar.gz": p for p in PLATFORMS}
    assets = {a["name"]: a for a in release["assets"]}
    base = URL + tag + "/"
    for name in (*expected, "SHA256SUMS"):
        asset = assets[name]
        if (asset["state"] != "uploaded" or asset["browser_download_url"] != base + name
                or not re.fullmatch("sha256:" + DIGEST, asset["digest"] or "")):
            raise ValueError("Invalid release asset metadata: " + name)
    manifest = fetch_asset(base + "SHA256SUMS")
    if "sha256:" + hashlib.sha256(manifest).hexdigest() != assets["SHA256SUMS"]["digest"]:
        raise ValueError("Checksum manifest digest mismatch")
    sums = {}
    for line in manifest.decode("ascii").splitlines():
        # sha256sum puts "*" before a name it read in binary mode, as it does on Windows.
        match = re.fullmatch("(" + DIGEST + ") [ *]([^/*]+)", line)
        if not match or match[2] in sums:
            raise ValueError("Unexpected checksum manifest entry")
        sums[match[2]] = match[1]
    # The manifest may list more release files (other targets, packages); only ours matter.
    if not set(expected) <= set(sums):
        raise ValueError("Checksum manifest must cover both expected archives")
    result = {}
    for name, platform in expected.items():
        checksum = sums[name]
        if assets[name]["digest"] != "sha256:" + checksum:
            raise ValueError("Asset digest mismatch: " + name)
        result[platform] = checksum
    return tag[1:], result


def update_formula(source, version, sums):
    def version_key(value):
        return tuple(map(int, value.split(".")))

    versions = re.findall(r'^  version "(' + VERSION + r')"$', source, re.M)
    if len(versions) != 1 or version_key(version) < version_key(versions[0]):
        raise ValueError("Unexpected formula version or downgrade")
    old = versions[0]
    rendered = source.replace(f'  version "{old}"\n', f'  version "{version}"\n', 1)
    for platform, checksum in sums.items():
        anchor = URL + 'v#{version}/rtok-v#{version}-' + platform + '.tar.gz'
        pattern = re.escape(f'url "{anchor}"') + r'\n(\s*sha256 ")' + DIGEST + '"'
        rendered, count = re.subn(pattern, lambda m: f'url "{anchor}"\n{m[1]}{checksum}"', rendered)
        if count != 1:
            raise ValueError("Expected one formula URL for " + platform)
    if old == version and rendered != source:
        raise ValueError("Published digests changed without a version bump")
    return rendered


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="write the formula after verification")
    args = parser.parse_args()
    formula = Path(__file__).resolve().parents[1] / "Formula" / "rtok.rb"
    version, sums = release_info(json.loads(fetch(API)), fetch)
    source = formula.read_text(encoding="utf-8")
    rendered = update_formula(source, version, sums)
    if args.apply and rendered != source:
        formula.write_text(rendered, encoding="utf-8")
    print(f"RTOK {version}: {'update available' if rendered != source and not args.apply else 'formula verified'}")


if __name__ == "__main__":
    main()
