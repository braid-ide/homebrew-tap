cask "braid" do
  version "0.456.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "db260cdbb660f6faebc91c658ecf2cd36bb7b52219690f76656170be7d89f700"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "72af7a107274777b0e46bb80f036c15e64fcd32cf24d526a3a6cf7112f0fa98e",
           x86_64_linux: "9c308e150dd8329066908fa96c5ec89985b2a670479fb3ae6ce6ee8744ba5161"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
