cask "braid" do
  version "0.545.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "7e3d64e6fdc72eb85e365fce43d49a587c4469128a6b2214b15cf01457db7c09"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "31522ebe2f493a5b0dddb62da0b2d07a2c79f5cce1ef7fd2a3867a4d11891927",
           x86_64_linux: "788c5b5e86a51e5bfa26bf9192dbf853891a90fb55d6e2752428d7db79463392"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
