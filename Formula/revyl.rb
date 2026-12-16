class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.40"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.40/revyl-darwin-arm64"
      sha256 "0e7af5648af0a43cdc56300d236401ec8de7fccc9e7d8d6bd5d692550accb546"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.40/revyl-darwin-amd64"
      sha256 "232691335670f34fb43cb2b6f134a0b0ed14f2f4c30e8c157e5617eea96fd1c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.40/revyl-linux-arm64"
      sha256 "1c6e46ad56b12d1d60b0f14a7b02ef9b0d108299ee8b20e536a0db81667c5cc2"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.40/revyl-linux-amd64"
      sha256 "ba9f40b3d4430239b617bdb288fafd84b540c71e4a837a8b03fff43350ebe821"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
