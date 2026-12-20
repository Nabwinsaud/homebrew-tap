cask "framecap" do
  version "0.2.2"
  sha256 "f2a89162d79153dddb391cfd236f0b1f03784e0c7c13a76c2da371a872884ea3"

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
