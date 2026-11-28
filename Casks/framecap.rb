cask "framecap" do
  version "0.2.1"
  sha256 "afa2cb9d9949722c46e6a6f1bd70bb49f47725a5947d84b12c77b3d6eb49b006"

  url "https://github.com/Nabwinsaud/framecap/releases/download/v#{version}/Framecap-#{version}.zip"
  name "Framecap"
  desc "Native screen recorder with camera bubble, area capture and clean audio"
  homepage "https://github.com/Nabwinsaud/framecap"

  depends_on macos: :sequoia

  app "Framecap.app"

  # Framecap isn't notarized yet; clear the download quarantine so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Framecap.app"],
                        writable_paths: ["Framecap.app"], writable_base: :appdir
  end

  zap trash: [
    "~/Library/Preferences/io.github.nabwinsaud.clip.plist",
    "~/Library/Preferences/io.github.nabwinsaud.framecap.plist",
    "~/Library/Saved Application State/io.github.nabwinsaud.framecap.savedState",
  ]
end
