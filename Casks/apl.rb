# تم توليده بـtools/make_package_manifests.py — متعدّلش بالإيد
cask "apl" do
  version "1.0.0-alpha.26"

  on_arm do
    sha256 "09223d49d5e35fcca1b44c6d976312190d0ab55848e625f5cf065641ea3f8692"
    url "https://github.com/AmmarBasha2011/APL/releases/download/v1.0.0-alpha.26/APL-1.0.0-alpha.26-macos-arm64.pkg"
  end
  on_intel do
    sha256 "cf5fba9c7bb6d9001e0f469a0cf324977dfba9da984c6c467b2220412a393de7"
    url "https://github.com/AmmarBasha2011/APL/releases/download/v1.0.0-alpha.26/APL-1.0.0-alpha.26-macos-intel.pkg"
  end

  name "APL"
  desc "Arabic-first programming language that runs on Python"
  homepage "https://ammarbasha2011.github.io/APL/"

  livecheck do
    skip "الإصدارات بتنشر بإيد، مفيش فحص تلقائي"
  end

  pkg "APL-#{version}-macos-#{Hardware::CPU.arm? ? "arm64" : "intel"}.pkg"

  uninstall pkgutil: "io.github.ammarbasha2011.apl"

  caveats <<~EOS
    المثبّت مش موقّع (مفيش شهادة توقيع كود)، فماك هيسألك مرة: كليك يمين على
    الحزمة واختار Open. تأكد من الملف بـ: عمار تحقق-تنزيل <الملف> --بصمات SHA256SUMS.txt
  EOS
end
