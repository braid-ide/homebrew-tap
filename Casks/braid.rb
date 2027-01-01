cask "braid" do
  version "0.533.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "c3dcb581b8d4f534f136a46d5fcbc78bfb91420cfa0f9630de77dc4f6dd669c6"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "491b49c83ee29ccc8be8fec3fb72c0ef055b071c63d9ebbd4bb02b82f41ecb29",
           x86_64_linux: "1aab01a2e90a21b143d2d7d79dd563598758f4020d29784bb23661fe20489371"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
