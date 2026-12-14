cask "ghostwire" do
  version "0.1.1"
  sha256 "a56fb14747685d2951bfe0c6fcc87419f2f0940237e6c308de505873fddfb66f"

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
