# homebrew-apl

Homebrew tap for **APL — لغة عمار البرمجية**, an Arabic-first programming language that runs on Python.

```
brew install --cask AmmarBasha2011/apl/apl
```

The cask installs the macOS `.pkg` (arm64 or intel, chosen automatically) from the
project's GitHub releases and checks the package's SHA-256 against the value pinned
in `Casks/apl.rb`.

## The installers are not code-signed

There is no code-signing certificate, so macOS warns on first launch: right-click the
package and choose **Open**. That warning does not mean the file is malicious, but it
does mean the checksum is how you verify a download: compare
`shasum -a 256 APL-<version>-macos-arm64.pkg` with the `SHA256SUMS.txt` on the same
release page.

- Project: https://github.com/AmmarBasha2011/APL
- Releases: https://github.com/AmmarBasha2011/APL/releases
- Site: https://ammarbasha2011.github.io/APL/
