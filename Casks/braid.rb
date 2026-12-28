cask "braid" do
  version "0.481.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "5bd9171dee460711339bb68c188f9de221dd0bbb0e695bfa81bb12775019f6bd"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "e4fe064377b97220f5c2729824878b19606419d3e2fe772f9c9dee504cfba582",
           x86_64_linux: "b4521c91c0c9b8ff4d79a0a0da58e07901323000ebf38f82231a5ebce10a9825"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
