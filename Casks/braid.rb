cask "braid" do
  version "0.489.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "b6f5e66605399d948938060a27ba1ef7d97f93f6d5a7a89a066b4db4e4def001"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "1036ab7f99158618fcbb6e57db986f7e6c062b1120f10d1fd48433578653c090",
           x86_64_linux: "8257c35812091d5d5b6bcf8b97487bab4adb5abc63f9d63215baaf4294d25de7"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
