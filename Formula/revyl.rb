class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.203"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.203/revyl-darwin-arm64"
      sha256 "da5a292f5eea1bf69dcda2c444ee15c6fc9e682c6d415b94e63f10c519504a81"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.203/revyl-darwin-amd64"
      sha256 "90afa3b5d47aade3ffeed062df549cd36ac8541566e630af97a1305875848db7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.203/revyl-linux-arm64"
      sha256 "b6bb91fde0bd653c0945c630c2bd814bc3c0564c9ebaaaa349ed40a61d9528c8"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.203/revyl-linux-amd64"
      sha256 "d762681b05ee22c40790d2013c1c475e535402cffd441779056f9bf5b1ec92a1"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
