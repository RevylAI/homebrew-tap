class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.195"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.195/revyl-darwin-arm64"
      sha256 "c787ddd4e373ac9ec3cd755709dff0e22c0ad56d57255dffd2fc278393f39833"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.195/revyl-darwin-amd64"
      sha256 "fc22ee48bcadfedb9a11a1a25d94dc76dbefab9bcb921567f7fd3e928600ae3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.195/revyl-linux-arm64"
      sha256 "db43cb6366f5efdd4974415539f55ef5d7af7d1a18ab4655358664f153bf1375"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.195/revyl-linux-amd64"
      sha256 "3307fb17c30fc2ca0c4b5872ee97cc08a250ba08130fa5260f3ff550430a0ff9"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
