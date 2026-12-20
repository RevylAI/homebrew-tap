class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.82"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.82/revyl-darwin-arm64"
      sha256 "45d33cca23fc642f6e85d490e926bc83c1c1f2ab5ca2e9acff1ff3151b5830f1"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.82/revyl-darwin-amd64"
      sha256 "06d9d0c7a3df794c145995612f52bfc29f6bde392126532fb1095a38dc1dfff6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.82/revyl-linux-arm64"
      sha256 "31801b12bb26dda117ca69a7119a5d9413e409f18e50fff0d839f3365091a67c"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.82/revyl-linux-amd64"
      sha256 "355c3d3885358425ee3fccb03d6d2053f8693d38ab01d0b13bbced0ab61ec1f1"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
