cask "hop-connect" do
  version "0.3.0"
  sha256 "64444389acab742ad6e9a3685649a34381e26c3ae11833f554f9e60a71bb612f"

  url "https://github.com/Nabwinsaud/hop/releases/download/v#{version}/Hop.zip"
  name "Hop"
  desc "Shares clipboard, media controls and files with an Android phone"
  homepage "https://github.com/Nabwinsaud/hop"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Hop.app"

  # Hop isn't notarized yet; clear the download quarantine so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Hop.app"],
                        writable_paths: ["Hop.app"], writable_base: :appdir
  end

  uninstall quit: "io.github.nabwinsaud.hop-connect"

  zap trash: [
    "~/Library/Application Support/hop",
    "~/Library/Preferences/io.github.nabwinsaud.hop-connect.plist",
  ]
end
