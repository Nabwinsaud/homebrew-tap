cask "clip" do
  version "0.2.0"
  sha256 "997f2e4b0c6e96a2f09e3d794f23812a65a2868bfdc02c64a6cef43f74e8d019"

  url "https://github.com/Nabwinsaud/clip/releases/download/v#{version}/Clip-#{version}.zip"
  name "Clip"
  desc "Native screen recorder with camera bubble, area capture and clean audio"
  homepage "https://github.com/Nabwinsaud/clip"

  depends_on macos: ">= :sequoia"

  app "Clip.app"

  # Clip isn't notarized yet; clear the download quarantine so it opens normally.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Clip.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/io.github.nabwinsaud.clip.plist",
    "~/Library/Saved Application State/io.github.nabwinsaud.clip.savedState",
  ]
end
