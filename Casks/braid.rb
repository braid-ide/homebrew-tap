cask "braid" do
  version "0.475.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "64c46037b72b8743680f869810ebbeae2426dfd7d30aad10ec0770158adedc38"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "9ed561f5e46f508eabf4011827fe67937814083663ad76418dfba923651461fb",
           x86_64_linux: "5d844c24c8841957754ef26bd23bce0b113021921acbd8941435b08253db8002"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
