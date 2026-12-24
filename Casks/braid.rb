cask "braid" do
  version "0.468.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "a2cbf0903ae34b856a6a40e814446594b5c59f0d07facb4161520cec19a9186e"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "fdf91200335bdb6cba337e75aba4be5a565df62c308e8320ffdb2d02097d408d",
           x86_64_linux: "bd13587a9f2fec3ca414c5e9e3cb5b5c84592c0edc9cd6903cc5e2a62b65a68e"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
