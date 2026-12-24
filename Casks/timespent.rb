cask "timespent" do
  version "1.0.0"
  sha256 "3da08765ac3f58ad14982dec77bcd66e97324210d99bd73360b17a9ced718f0b"

  url "https://github.com/Nabwinsaud/timespent/releases/download/v#{version}/Timespent.zip"
  name "Timespent"
  desc "Shows when your computer was awake, asleep or off, and your top apps"
  homepage "https://github.com/Nabwinsaud/timespent"

  depends_on macos: :sonoma

  app "Timespent.app"

  # Timespent isn't notarized yet; clear the download quarantine so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Timespent.app"],
                        writable_paths: ["Timespent.app"], writable_base: :appdir
  end

  uninstall quit: "io.github.nabwinsaud.timespent"

  zap trash: [
    "~/Library/Application Support/Timespent",
    "~/Library/Preferences/io.github.nabwinsaud.timespent.plist",
  ]
end
