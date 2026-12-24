class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.97"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.97/revyl-darwin-arm64"
      sha256 "5033a55ef04f9e98c495a8da74c8232dcb6f943d7eb90c2cc23ce3d9e5faddc9"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.97/revyl-darwin-amd64"
      sha256 "ba03c7be2c35f87e442f7ac0ed9534929d05524a46d2c7667d85a1450eca3222"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.97/revyl-linux-arm64"
      sha256 "fac40d77761f40e3479c40ee9ec81374cf083db61f7bddbc9783568774a3dc4d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.97/revyl-linux-amd64"
      sha256 "f7a266eb25af11da268c1617ac7e5b7cbe707a5f5f589ca2ca63e6186e75b6d0"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
