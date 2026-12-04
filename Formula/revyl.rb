class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.156"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.156/revyl-darwin-arm64"
      sha256 "08a21b868d94d8d3e88fe76ac23c6a00535824598a3973bf06756df628fdc6f1"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.156/revyl-darwin-amd64"
      sha256 "31c5696e1d3fa35561d2daaeae505859670dcecc687bf1efbbc839ceb71f6e61"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.156/revyl-linux-arm64"
      sha256 "772b923d2e39e193b2c65658ec2d1e0da0f4e3e083ccbef54148c37b208f5462"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.156/revyl-linux-amd64"
      sha256 "259695264241d2c263365b244ab6943900f43297ff7cdf1688ffc859d4c7a3a3"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
