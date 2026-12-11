# APL (لغة عمار البرمجية) — Arabic-first programming language that runs on Python.
#
# The Linux release asset is a .deb that installs a self-contained tree in /opt/apl
# (the `apl` launcher plus its own Python). Homebrew cannot install a .deb, so this
# formula unpacks the payload into the keg and links the launcher into bin.
class AplLang < Formula
  desc "Arabic-first programming language that runs on Python"
  homepage "https://ammarbasha2011.github.io/APL/"
  url "https://github.com/AmmarBasha2011/APL/releases/download/v1.0.0-alpha.26/APL-1.0.0-alpha.26-linux-amd64.deb"
  sha256 "435c1e66d62d3d1848999b2104608f4c115d7cbc2ab2e07f8acf92756d818b16"
  version "1.0.0-alpha.26"
  license "PSF-2.0"

  depends_on :linux

  def install
    # A .deb is an `ar` archive holding control.tar.* and data.tar.*.
    system "ar", "x", cached_download.to_s
    system "tar", "xf", Dir["data.tar.*"].first
    prefix.install "opt/apl"
    bin.install_symlink prefix/"apl/apl" => "apl"
    bin.install_symlink prefix/"apl/apl" => "عمار"
  end

  def caveats
    <<~EOS
      The installer is not code-signed. Check the download against the
      SHA256SUMS.txt published with the release before running it.

      Docs ship with the keg: #{opt_prefix}/apl/APL-Docs
    EOS
  end

  test do
    assert_match "APL", shell_output("#{bin}/apl نسخة")
  end
end
