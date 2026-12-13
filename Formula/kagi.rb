class Kagi < Formula
  desc "Agent-native Rust CLI for Kagi subscribers with JSON-first output"
  homepage "https://github.com/Microck/kagi-cli"
  version "0.25.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.1/kagi-v0.25.1-aarch64-apple-darwin.tar.gz"
      sha256 "6b3c2317ad5ed2cacab0ab83782a747b4a1361816431b26d54a004fc53f96205"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.1/kagi-v0.25.1-x86_64-apple-darwin.tar.gz"
      sha256 "97a3f44583a781ff0cae075052097987e511d31f7c07dbfaf785c2cfe1739164"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.1/kagi-v0.25.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b58ca1e79430e64f362ad24118950c13006ed8257221ad021ea66d80065946a"
    end

    if Hardware::CPU.intel?
      url "https://github.com/Microck/kagi-cli/releases/download/v0.25.1/kagi-v0.25.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89d1da23a183d88c97de745f7f907b800c72b11e8f2a2fae668aed59d68eb110"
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
