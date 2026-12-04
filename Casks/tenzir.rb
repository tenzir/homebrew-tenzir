cask "tenzir" do
  arch arm: "arm64"

  version "6.23.4"
  sha256 "5fabc49a3b5b081bd12b63033503927943cd48259bb177ee459e0bdee7229922"

  url "https://github.com/tenzir/tenzir/releases/download/v#{version}/tenzir-#{version}-#{arch}-darwin-static.pkg"
  name "Tenzir"
  desc "Data pipelines for security teams"
  homepage "https://github.com/tenzir/tenzir"

  livecheck do
    skip "Managed by tenzir/tenzir release automation."
  end

  depends_on arch: :arm64
  depends_on :macos

  pkg "tenzir-#{version}-#{arch}-darwin-static.pkg"
  binary "/opt/tenzir/bin/tenzir"

  uninstall pkgutil: "com.tenzir.tenzir.runtime"
end
