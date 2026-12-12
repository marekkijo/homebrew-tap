#!/usr/bin/env python3
"""Writes Casks/7zip*.rb for one release of marekkijo/7zip-mac.

Usage: ./gen_casks.py <tag> <SHA256SUMS.txt>
  e.g. ./gen_casks.py v1.0.0 ~/Downloads/SHA256SUMS.txt

Homebrew gets the Lite variant (engine: Homebrew sevenzip, RAR via unar).
`7zip` = Graphite document icons; `7zip-<set>` = the other icon sets.
All of them install 7-Zip.app, so they conflict with each other.
"""
import os
import sys

SETS = ["graphite", "light", "dark", "classic", "accent",
        "accent-light", "accent-dark", "accent-silver", "accent-midnight"]
TITLES = {"graphite": "Graphite", "light": "Light", "dark": "Dark", "classic": "Classic colors",
          "accent": "Accent", "accent-light": "Accent Light", "accent-dark": "Accent Dark",
          "accent-silver": "Accent Silver", "accent-midnight": "Accent Midnight"}


def token(s):
    return "7zip" if s == "graphite" else f"7zip-{s}"


def main():
    tag, sums = sys.argv[1], sys.argv[2]
    shas = {}
    for line in open(sums):
        sha, name = line.split()
        shas[name.lstrip("*")] = sha
    version = tag[1:] if tag.startswith("v") else tag
    here = os.path.dirname(os.path.abspath(__file__))
    for s in SETS:
        part = "" if s == "graphite" else f"-{s}"
        dmg = f"7-Zip-{version}{part}-lite.dmg"
        if dmg not in shas:
            print("skipped", token(s), "(no", dmg, "in the release)")
            continue
        others = ", ".join(f'"{token(o)}"' for o in SETS if o != s)
        icons = "" if s == "graphite" else f", {TITLES[s]} document icons"
        rb = f'''cask "{token(s)}" do
  version "{version}"
  sha256 "{shas[dmg]}"

  url "https://github.com/marekkijo/7zip-mac/releases/download/v#{{version}}/7-Zip-#{{version}}{part}-lite.dmg"
  name "7-Zip"
  desc "Unofficial native GUI for the 7-Zip archiver{icons}"
  homepage "https://github.com/marekkijo/7zip-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: [{others}]
  depends_on macos: ">= :sonoma"
  depends_on formula: ["sevenzip", "unar"]

  app "7-Zip.app"

  zap trash: [
    "~/Library/Application Scripts/com.marekkijo.SevenZipManager.FinderExtension",
    "~/Library/Containers/com.marekkijo.SevenZipManager.FinderExtension",
    "~/Library/Preferences/com.marekkijo.SevenZipManager.plist",
    "~/Library/Saved Application State/com.marekkijo.SevenZipManager.savedState",
  ]
end
'''
        with open(os.path.join(here, "Casks", f"{token(s)}.rb"), "w") as f:
            f.write(rb)
        print("wrote", token(s))


if __name__ == "__main__":
    main()
