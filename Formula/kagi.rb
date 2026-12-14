class Kagi < Formula
  desc "Agent-native Rust CLI for Kagi subscribers with JSON-first output"
  homepage "https://github.com/Microck/kagi-cli"
  version "0.25.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.2/kagi-v0.25.2-aarch64-apple-darwin.tar.gz"
      sha256 "16c6201683323bd752473f7661ae80b99bb49dae5f6c0ed4d922cf3f28e810fc"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.2/kagi-v0.25.2-x86_64-apple-darwin.tar.gz"
      sha256 "8a0aa71d1beee0032b7aaf49789d949cea03c67a5b013b39c8d06af9f15cf2f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.2/kagi-v0.25.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7698c7d9d98ff18c965b48c93a44b22af0c78f3c7d2cad38bd45da64ead74ec8"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.2/kagi-v0.25.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31db1be197dac4a1924de4f29780dac9a5efda6e37268d473e5e00ce7557b924"
    end
  end

  def install
    bin.install "kagi"
    generate_completions_from_executable(bin/"kagi", "completion", "generate")
  end

  test do
    assert_match "Usage: kagi [OPTIONS] [COMMAND]", shell_output("#{bin}/kagi --help")
  end
end
