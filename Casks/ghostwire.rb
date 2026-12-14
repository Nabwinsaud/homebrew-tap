cask "ghostwire" do
  version "0.1.0"
  sha256 "c741d88d1c1fff3ecb1a443fe437fa5189bdaaed0f6508e41fa1f47bf17bc56f"

  url "https://github.com/Nabwinsaud/ghostwire/releases/download/v#{version}/Ghostwire-#{version}.zip"
  name "Ghostwire"
  desc "Local HTTPS intercepting proxy for web security testing"
  homepage "https://github.com/Nabwinsaud/ghostwire"

  depends_on macos: ">= :sonoma"

  app "Ghostwire.app"

  caveats <<~EOS
    Ghostwire is not notarized yet. On first launch macOS will block it:
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS

  zap trash: [
    "~/Library/Application Support/Ghostwire",
    "~/Library/Preferences/app.ghostwire.plist",
  ]
end
