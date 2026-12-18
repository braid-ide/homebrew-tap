cask "braid" do
  version "0.388.0"
  arch arm: "arm64", intel: "amd64"

  on_macos do
    sha256 "176c736917159ee0be226cdb0398636339ab9cefca19960f19952f4d1facf661"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-macos-arm64.zip"
    depends_on arch: :arm64
    depends_on macos: :golden_gate
    app "Braid.app"
  end

  on_linux do
    sha256 arm64_linux:  "ae40264f9c0097cc63d4bc36082e78537c8904296913974d5847d0cfc6c5cb9b",
           x86_64_linux: "2eb72983a1824437fc68af60853a7625dc641f4661cea80734d1dda050b93f5d"
    url "https://github.com/braid-ide/braid-ide/releases/download/v#{version}/Braid-linux-#{arch}.AppImage"
    app_image "Braid-linux-#{arch}.AppImage", target: "Braid.AppImage"
  end

  name "Braid"
  desc "Agentic IDE"
  homepage "https://github.com/braid-ide/braid-ide"
end
