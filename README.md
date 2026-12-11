# homebrew-apl

Homebrew tap for **APL — لغة عمار البرمجية**, an Arabic-first programming language that runs on Python.

## macOS

```
brew install --cask AmmarBasha2011/apl/apl
```

The cask installs the macOS `.pkg` (arm64 or intel, chosen automatically) from the
project's GitHub releases and checks the package's SHA-256 against the value pinned
in `Casks/apl.rb`.

## Linux

```
brew install ammarbasha2011/apl/apl-lang
```

The Linux release asset is a `.deb`. Homebrew cannot install a `.deb`, so
`Formula/apl-lang.rb` unpacks the payload into the keg and links `apl` and `عمار`
into `bin`. It needs `ar` from binutils to unpack, and it installs the same
self-contained tree the `.deb` installs (launcher, its own Python, and the docs
under the keg's `apl/APL-Docs`).

If you are on Debian or Ubuntu, the `.deb` from the release page is the simpler
route; this formula is for people who already manage their tools with Homebrew.

## The installers are not code-signed

There is no code-signing certificate, so macOS warns on first launch: right-click the
package and choose **Open**. That warning does not mean the file is malicious, but it
does mean the checksum is how you verify a download: compare
`shasum -a 256 APL-<version>-macos-arm64.pkg` (or `sha256sum` on the `.deb`) with the
`SHA256SUMS.txt` on the same release page.

- Project: https://github.com/AmmarBasha2011/APL
- Releases: https://github.com/AmmarBasha2011/APL/releases
- Site: https://ammarbasha2011.github.io/APL/
