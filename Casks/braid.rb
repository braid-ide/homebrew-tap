cask "braid" do
  version "0.408.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "491190c692ed9c3ecc8e2d9a7bc8f3bec11f4df080b33f17fe9d56589df28013"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "6224b601d8e83eb5b19db8397f5228f6bc9af31f2edb4851fb802cb3a86a48fb",
           x86_64_linux: "a785b1267e4402d6bce3805c8be56d0b6ea4a523d0e63c11fec1686b19799556"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
