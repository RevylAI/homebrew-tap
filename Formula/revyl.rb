class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.10/revyl-darwin-arm64"
      sha256 "ae100dcc492f13bb00cfa9882e86c3eeeb58a112bf6c982f22a5bd9d8fe6d851"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.10/revyl-darwin-amd64"
      sha256 "415d085550a996db88c08baa61411b0db23fcf7ddea60523fe29bcb85c2f29f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.10/revyl-linux-arm64"
      sha256 "de8f45fa56715ae9624eb739ddfdc472797a43e1756d3c8565f3e9b2528bbc65"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.10/revyl-linux-amd64"
      sha256 "50186b537ac4db3bbc8f8b02acae4cad6919e621c66c1693990421b153975737"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
