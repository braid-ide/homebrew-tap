cask "braid" do
  version "0.395.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "a66e25a1ea8f504409c2c15ba485e85d75a3b7379d4a3ffbbf242791c9e13cf5"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "6bcf74b29706181217f39a93498be602826fea0be954d446b8f5d5fa044ae2e0",
           x86_64_linux: "526790cb7e2d918af5aa0b1d5494f1414af3d31def17e10c802dc8e002495d97"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
