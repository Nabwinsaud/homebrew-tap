cask "ghostwire" do
  version "0.1.3"
  sha256 "51dab73ece40b35614651a3a8f0e3c3e74e89313b34df09b0079ab050e6374c9"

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
