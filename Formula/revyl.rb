class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.134"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.134/revyl-darwin-arm64"
      sha256 "f44323ca84b9618751d45ad1fa7a3e90206d7f7c121ce0a28c6ffbaf67eff2d1"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.134/revyl-darwin-amd64"
      sha256 "25e526d1dc6d0ee6573438d7301ae7064e9db93f3369a27d06a28b59a57885ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.134/revyl-linux-arm64"
      sha256 "b466e52f46db98b0317ab178cca2e6e73451b8e9814e8bdf22350d20324ca410"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.134/revyl-linux-amd64"
      sha256 "d6a77a74e5a029802edf52b1281d5180f3198d0a8e799bd4be48ed1d8c1b02ec"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
