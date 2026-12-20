"""Offline coverage for the RTOK stable update boundary."""
import hashlib
import re
import runpy
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sync = runpy.run_path(str(ROOT / "scripts/sync-rtok.py"))
info, render = sync["release_info"], sync["update_formula"]
URL = sync["URL"]


def fixture():
    tag = "v0.20.1"
    names = [f"rtok-{tag}-macosArm64.tar.gz", f"rtok-{tag}-linuxX64.tar.gz"]
    checksums = ["a" * 64, "b" * 64]
    manifest = "".join(f"{sha}  {name}\n" for name, sha in zip(names, checksums)).encode()
    assets = [
        dict(name=name, state="uploaded", browser_download_url=f"{URL}{tag}/{name}", digest="sha256:" + sha)
        for name, sha in zip(names + ["SHA256SUMS"], checksums + [hashlib.sha256(manifest).hexdigest()])
    ]
    return dict(tag_name=tag, draft=False, prerelease=False, assets=assets), manifest


class SyncRtokTest(unittest.TestCase):
    def test_refresh_both_architectures_and_idempotence(self):
        release, manifest = fixture()
        version, sums = info(release, lambda _: manifest)
        old = re.sub(r'^  version "[0-9.]+"$', '  version "0.20.0"',
                     (ROOT / "Formula" / "rtok.rb").read_text(), flags=re.M)
        result = render(old, version, sums)
        self.assertIn('version "0.20.1"', result)
        for checksum in sums.values():
            self.assertIn(f'sha256 "{checksum}"', result)
        self.assertEqual(render(result, version, sums), result)

    def test_reject_prerelease_and_draft(self):
        for flag in ("draft", "prerelease"):
            release, manifest = fixture()
            release[flag] = True
            with self.assertRaisesRegex(ValueError, "stable"):
                info(release, lambda _: manifest)

    def test_reject_tampered_manifest_or_asset(self):
        release, manifest = fixture()
        with self.assertRaisesRegex(ValueError, "manifest digest"):
            info(release, lambda _: manifest + b"tampered")
        release["assets"][0]["digest"] = "sha256:" + "c" * 64
        with self.assertRaisesRegex(ValueError, "Asset digest"):
            info(release, lambda _: manifest)

    def test_reject_downgrade_and_changed_digest_of_same_tag(self):
        formula = (ROOT / "Formula" / "rtok.rb").read_text()
        with self.assertRaisesRegex(ValueError, "downgrade"):
            render(formula, "0.0.1", {})
        version = re.search(r'version "([0-9.]+)"', formula)[1]
        with self.assertRaisesRegex(ValueError, "without a version bump"):
            render(formula, version, {"macosArm64": "c" * 64, "linuxX64": "d" * 64})


if __name__ == "__main__":
    unittest.main()
