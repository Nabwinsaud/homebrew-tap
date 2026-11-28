class Mantra < Formula
  desc "Keyboard-first PostgreSQL terminal IDE"
  homepage "https://github.com/Nabwinsaud/mantra"
  url "https://github.com/Nabwinsaud/mantra/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "ce9a7d7fed9725d57ec6f276f21d5a3966838da5159bbdf104300cf4499cb6bf"
  license "MIT"
  head "https://github.com/Nabwinsaud/mantra.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "mantra #{version}", shell_output("#{bin}/mantra --version")
  end
end
