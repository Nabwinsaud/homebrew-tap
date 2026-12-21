class Mantra < Formula
  desc "Keyboard-first PostgreSQL terminal IDE"
  homepage "https://github.com/Nabwinsaud/mantra"
  version "0.4.3"
  license "MIT"

  # macOS installs the ready-built program, so nobody has to download Rust and LLVM.
  on_macos do
    on_arm do
      url "https://github.com/Nabwinsaud/mantra/releases/download/v0.4.3/mantra-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "e50afa821ecc0879b31d5193cb2d13d9aa8b9a3000fb3508f349e50f0ed846a3"
    end
    on_intel do
      url "https://github.com/Nabwinsaud/mantra/releases/download/v0.4.3/mantra-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "ab2bb12f893b0f09a73f878443da8d4b47aab0277698ff67da7ba40e0386566f"
    end
  end

  on_linux do
    url "https://github.com/Nabwinsaud/mantra/archive/refs/tags/v0.4.3.tar.gz"
    sha256 "b5ae9d746d3ff557569972a58141ef2b6b222114083840acff28187d6b19c496"
    depends_on "rust" => :build
  end

  head do
    url "https://github.com/Nabwinsaud/mantra.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head? || OS.linux?
      system "cargo", "install", *std_cargo_args(path: ".")
    else
      bin.install "mantra"
    end
  end

  test do
    assert_match "mantra #{version}", shell_output("#{bin}/mantra --version")
  end
end
