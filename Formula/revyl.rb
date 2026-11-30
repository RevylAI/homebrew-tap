class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.113"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.113/revyl-darwin-arm64"
      sha256 "fa6ddf30f49c98d8ce6042922b7e9ec20cd5aca2a8cc1e51478691eb6b108316"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.113/revyl-darwin-amd64"
      sha256 "83c6db423b51b63c988bf9d10d57a4ae23b2c5356577d1cee93b5304f27611c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.113/revyl-linux-arm64"
      sha256 "f16cd5ed9ab6b01b7937265feb71f04788b2b0e26cbf422290c5e28c176eb24f"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.113/revyl-linux-amd64"
      sha256 "ffe9b9438008550962652adc547620e905a2a561b995efec8534c2ad053ecec2"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
