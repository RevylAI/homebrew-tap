class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.87"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.87/revyl-darwin-arm64"
      sha256 "d1462ffc5e33fc0caf5bbe6ee245242fce7006c61a71b45893a2af7571f721d1"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.87/revyl-darwin-amd64"
      sha256 "8772de44d97b2f1d61add91f4d7643e705665522bf700cb8656833fcb64e2d0a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.87/revyl-linux-arm64"
      sha256 "f4988131e02627f5d7206e3cf495dd32dedf024cef45b1df673c5f6d3777a245"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.87/revyl-linux-amd64"
      sha256 "43b28c483e850a4cd9da46994e471e9fd956421c4c29514e7422a5a1b7ff938f"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
