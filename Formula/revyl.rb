class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.80"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.80/revyl-darwin-arm64"
      sha256 "11af93bbe737d9228fb0cd7377449446d4e56e7ecc1a8821aafeaac683c89e4e"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.80/revyl-darwin-amd64"
      sha256 "55bc3567b685ab9b59d200f96f150dcd4902483aed25d27cf70c075ccf013930"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.80/revyl-linux-arm64"
      sha256 "1929371c6ee973a881e1a6b94c6e10dabe38d642c77c211874b22746a7659feb"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.80/revyl-linux-amd64"
      sha256 "0429675290294aa90e723b9256cf8a00a9f4dcab4ebf673affcd5e6a17f0617b"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
