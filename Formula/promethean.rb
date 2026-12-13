class Promethean < Formula
  desc "Promethean Holographic Blockchain (PROM) CLI and P2P micro-shard node"
  homepage "https://github.com/The-Promethean-Society/promethean"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/The-Promethean-Society/promethean/releases/download/v0.1.1/promethean-cli-macos-arm64.tar.gz"
    sha256 "f053a5ac5c92d8b651781dc0d80d6c538a2b013165ef2b55b685dbaf42fba14c"
  end

  on_linux do
    url "https://github.com/The-Promethean-Society/promethean/releases/download/v0.1.1/promethean-cli-linux-x86_64.tar.gz"
    sha256 "3999a3711306a6a3cfbc400ed360f230bd8f4e130b15278b0655d2b794f3fd4c"
  end

  def install
    bin.install "promethean-cli"
  end

  test do
    assert_match "PROM Sim OK", shell_output("#{bin}/promethean-cli")
  end
end
