# Homebrew tap: 7-Zip for macOS

Unofficial native macOS GUI for the 7-Zip archiver: [marekkijo/7zip-mac](https://github.com/marekkijo/7zip-mac).

```bash
brew install --cask marekkijo/tap/7zip
```

This installs the **Lite** variant: it uses Homebrew's `sevenzip` (7zz) as the engine and
`unar` for RAR archives; both are installed automatically. The **Full** variant, with the
official 7zz bundled, is on the [releases page](https://github.com/marekkijo/7zip-mac/releases).

## Document icon sets

`7zip` uses the Graphite document icons. Other sets are separate casks (install one):

| Cask | Icons |
| --- | --- |
| `7zip` | Graphite (default) |
| `7zip-light` | Light |
| `7zip-dark` | Dark |
| `7zip-classic` | Classic colours |
| `7zip-accent` | Accent |
| `7zip-accent-light` | Accent Light |
| `7zip-accent-dark` | Accent Dark |
| `7zip-accent-silver` | Accent Silver |
| `7zip-accent-midnight` | Accent Midnight |

## Updating (maintainer)

```bash
gh release download vX.Y.Z -R marekkijo/7zip-mac -p SHA256SUMS.txt -D /tmp
./gen_casks.py vX.Y.Z /tmp/SHA256SUMS.txt
```
