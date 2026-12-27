cask "braid" do
  version "0.477.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "777f99b1cbf33c92db7a8d1610e0230826a885e09216254143a19f8f0d8ce0aa"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "160147d391ef8dff3b9cc9424a38c659e74daaf804f90cd263e87a6704d7711c",
           x86_64_linux: "cbb9f07ac4b38f7b05da245517f5aaa84c1d11000e228ba49a3318287d7acea9"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
