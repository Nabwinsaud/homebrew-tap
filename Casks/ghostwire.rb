cask "ghostwire" do
  version "0.1.2"
  sha256 "c95ef675a8bbdd26adbf9a38d3641d14e435f5a265e83cbeb16188e5f61c3733"

  url "https://github.com/Nabwinsaud/ghostwire/releases/download/v#{version}/Ghostwire-#{version}.zip"
  name "Ghostwire"
  desc "Local HTTPS intercepting proxy for web security testing"
  homepage "https://github.com/Nabwinsaud/ghostwire"

  depends_on macos: :sonoma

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
