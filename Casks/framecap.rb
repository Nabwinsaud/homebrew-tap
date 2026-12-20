cask "framecap" do
  version "0.2.3"
  sha256 "4b502769d2d507689b7a7fab812e97d81d147fc7f184f29deb0ae9e5bf4a608e"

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
