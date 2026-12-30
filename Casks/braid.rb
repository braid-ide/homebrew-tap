cask "braid" do
  version "0.493.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "71b67900b9cb4884579425045d9980ebd97c928b38f6b4237dc7fc2b0a736597"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "28788f105e9fb0ecd87199157bebceedb7eaa4d153c359c3ec437cb708a8f42c",
           x86_64_linux: "adc1cf6ca6fc6c48e1f71f770f9ead32040a9736482f25831c9ab3926f22662a"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
