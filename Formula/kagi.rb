class Kagi < Formula
  desc "Agent-native Rust CLI for Kagi subscribers with JSON-first output"
  homepage "https://github.com/Microck/kagi-cli"
  version "0.24.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.3/kagi-v0.24.3-aarch64-apple-darwin.tar.gz"
      sha256 "8e665d9d8a67f9dcfcd6964771c85ccf1d8564b0b98109f1bda978bb0a32a209"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.3/kagi-v0.24.3-x86_64-apple-darwin.tar.gz"
      sha256 "eb78e8f93101881418d9177bbb6f926e82b27d9f193e625f63dbf7b3cab79dad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.3/kagi-v0.24.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "327a33165386817741b597ac958f3f0bccd01a23b87f86be1792202f1f70de29"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.24.3/kagi-v0.24.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a00e06ecced15fd05301cd8e8cf361fee3cb3d99735a824522430c864aa4e25"
    end
  end

  def install
    bin.install "kagi"
  end

  test do
    assert_match "Usage: kagi [OPTIONS] [COMMAND]", shell_output("#{bin}/kagi --help")
  end
end
