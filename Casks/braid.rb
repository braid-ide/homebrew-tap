cask "braid" do
  version "0.516.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "cab741f56e7f80c82ca2542514b9ad9d56e085d4030f7b4a18d09b2e423bec47"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "bc50887ece7b41977fa6dd137302836e8ea2cd0d98518bcfd0c84653a1c5dad0",
           x86_64_linux: "e6236ff0afc638f6169f0b45a5742c80d8aa66b4b8dfaff5d20992574f681ebf"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
