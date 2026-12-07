class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.181"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.181/revyl-darwin-arm64"
      sha256 "898d7d3438f1b16e85e4148991ee6ce5e8c1db7316e69412aa574da183c327ca"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.181/revyl-darwin-amd64"
      sha256 "7ed4db8eb6e716d237825a0fd6c5273b28724883f4ecda4c4d6f471215c0cfb1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.181/revyl-linux-arm64"
      sha256 "da3d2df66741ff0a5516cf47c1140af89ff37a25e77560a2bd6af0368eed88bb"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.181/revyl-linux-amd64"
      sha256 "98d0afe6b713b7a42f320198471e812d134ede5871ff3fa51db0f660555fc374"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
