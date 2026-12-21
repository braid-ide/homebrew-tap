cask "braid" do
  version "0.423.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "f264fcb43d05bd55d48dda5ae0973a05701eedb156f05720aa00a6313ae62498"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "2297dba554a8d812c77abea0d6f7c316b4a242c626742dba38831118e8a8639e",
           x86_64_linux: "28a6014e88f96ce45dca9b97aca681f6754793f8806952e7dc6d6e193edecba6"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
