class Kagi < Formula
  desc "Agent-native Rust CLI for Kagi subscribers with JSON-first output"
  homepage "https://github.com/Microck/kagi-cli"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.0/kagi-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "f81140c9716e8586637fb3cfadbcdd8c11b6a0fc05c6895bd8fcc29f16bc6c66"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.0/kagi-v0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "f0a28a936b5e2dd1a86b315994521d66a9d64bc1fe50751cd8b27b4be22a4261"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.0/kagi-v0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e98cbff79d642d01df6715ca49a2e2e6effefb2ff83c28fcf9a8083d0e4599d"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.0/kagi-v0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99ecbc041a1e1163b1fab8212ecb193fb6d75ff0229cb5f7f571fb29ef5fb8be"
    end
  end

  def install
    bin.install "kagi"
  end

  test do
    assert_match "Usage: kagi [OPTIONS] [COMMAND]", shell_output("#{bin}/kagi --help")
  end
end
