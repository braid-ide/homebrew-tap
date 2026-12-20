cask "braid" do
  version "0.412.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "bfa5463b0a92d08da502cfcbc93d8ad17cdbde1cda40b7a384c6009484330ff3"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "788f80cd8f3982f9a10270aa63689f0f440d8c180ceca67bcd15c7fbf7c7bc7d",
           x86_64_linux: "c0a60af0bf81c5fe73ed843855387fc82fa5a55be5473112700aeb69e8a892aa"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
