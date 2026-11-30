class Kagi < Formula
  desc "Agent-native Rust CLI for Kagi subscribers with JSON-first output"
  homepage "https://github.com/Microck/kagi-cli"
  version "0.24.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.2/kagi-v0.24.2-aarch64-apple-darwin.tar.gz"
      sha256 "bf570af343c53f9d44b7eaeda58cfdadb2023aa2dde8b5a264250a47e1d1c374"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.2/kagi-v0.24.2-x86_64-apple-darwin.tar.gz"
      sha256 "4c7effea916f87494e7edc3d60477db3785a98fdc162d561dbee42fedb774017"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.2/kagi-v0.24.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca65198d5505def5b525e9856e37a3544d22e93c4c0803571af3714e0156b165"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.2/kagi-v0.24.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73dc3c047398a08660207caeb5c5062dcf61e28906e769c951080c68db226d37"
    end
  end

  def install
    bin.install "kagi"
  end

  test do
    assert_match "Usage: kagi [OPTIONS] [COMMAND]", shell_output("#{bin}/kagi --help")
  end
end
