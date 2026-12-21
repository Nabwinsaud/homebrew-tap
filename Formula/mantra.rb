class Mantra < Formula
  desc "Keyboard-first PostgreSQL terminal IDE"
  homepage "https://github.com/Nabwinsaud/mantra"
  url "https://github.com/Nabwinsaud/mantra/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "4965a46c2cfd06b37f236787d06b5aa9d6cf61648898d91bc3c64596a33113c0"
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
