cask "tick" do
  version "1.1.1"
  sha256 "27a139d0525c394c7f1d957f5200086e088a9fdc38a198cb4e81bb378bf0524b"

  url "https://github.com/Nabwinsaud/tick/releases/download/v#{version}/Tick.zip"
  name "Tick"
  desc "Tiny floating clock that follows the colours of the sky"
  homepage "https://github.com/Nabwinsaud/tick"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tick.app"

  # Tick isn't notarized yet; clear the download quarantine so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tick.app"],
                        writable_paths: ["Tick.app"], writable_base: :appdir
  end

  uninstall quit: "io.github.nabwinsaud.tick"

  zap trash: "~/Library/Preferences/io.github.nabwinsaud.tick.plist"
end
