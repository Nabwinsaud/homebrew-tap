class Mantra < Formula
  desc "Keyboard-first PostgreSQL terminal IDE"
  homepage "https://github.com/Nabwinsaud/mantra"
  version "0.4.4"
  license "MIT"

  # macOS installs the ready-built program, so nobody has to download Rust and LLVM.
  on_macos do
    on_arm do
      url "https://github.com/Nabwinsaud/mantra/releases/download/v0.4.4/mantra-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "c0cd7dea1987b2afb0f018111a3357d1cac05b26c2a7692dcdb14a5ddb4f8c70"
    end
    on_intel do
      url "https://github.com/Nabwinsaud/mantra/releases/download/v0.4.4/mantra-0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "6b1fe6e8101d202e800f7f848363311094b2b4bba46a72eae945f858e33cf912"
    end
  end

  on_linux do
    url "https://github.com/Nabwinsaud/mantra/archive/refs/tags/v0.4.4.tar.gz"
    sha256 "c2bb60cf58b70f889f6eb1f57f9196fbef6f3f5432752e71521dd54e0ef435a4"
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
