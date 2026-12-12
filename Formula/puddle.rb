class Puddle < Formula
  desc "CLI for Raindrop.io"
  homepage "https://github.com/howenyap/puddle"
  license "MIT"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/howenyap/puddle/releases/download/v0.3.0/puddle-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2fcf081f719f7e20d4300430e652bb70b3aa5ec131eb269d63ecc4bd188eb925"
    end
  end

  def install
    bin.install "puddle"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/puddle --version")
  end
end

