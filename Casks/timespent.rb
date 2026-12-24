cask "timespent" do
  version "1.0.1"
  sha256 "6928df4fc033ba0f71bfc6214110ab95f9bfd441f23e2120e16ea243a7bd1aa3"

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
