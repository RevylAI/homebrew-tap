class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.56"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.56/revyl-darwin-arm64"
      sha256 "cce621d69b45e9a47aff77f9685494f827f0f68e1f9c8f2fc903ff4eacdf9826"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.56/revyl-darwin-amd64"
      sha256 "1ff7e49543e860d0f63753bac332c8f46a8b200e39f36e446ce28391b447bea9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.56/revyl-linux-arm64"
      sha256 "fe56d75f78493348330ad2b705f7f4e88e7caf2192e4b6908d49b00fd228af1e"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.56/revyl-linux-amd64"
      sha256 "e137a2d4e75725449d18279e5da5ca7b1153072dd4a075c5c7ede52a2c48dc25"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
