cask "hop-connect" do
  version "0.1.1"
  sha256 "728b3dc01531bebccf9007d88ece02c9123b6463ad35103ef861cfd401e20a02"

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
