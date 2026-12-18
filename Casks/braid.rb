cask "braid" do
  version "0.398.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "ea62b0ecb62f756a50bcc8ace12fa5b4a3d858410e6cb65c66e8d964da389a4a"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "6433e69484151ceaf6f3b8c0f9f263293ff5c8b60e4d9ee6f212d3c6baaa9e38",
           x86_64_linux: "1c9648a79eff69009cb3dd548188baf0c5f34e17347334dc4761910a91ef457e"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
