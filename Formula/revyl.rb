class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.83"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.83/revyl-darwin-arm64"
      sha256 "9102952bd8a7c5f83da96b5a74fedad79e8449018c0359a023607a6cceec3884"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.83/revyl-darwin-amd64"
      sha256 "d7d22ded082a796f0177a223c545715b4f6d86552e50655b36598bc33d6cfc33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.83/revyl-linux-arm64"
      sha256 "4ff354a11700008928bb46182bb37a86b70cbab3270af1b5f586a781171fd8f3"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.83/revyl-linux-amd64"
      sha256 "889226963e5f38081e6f64c7bfaa18e601cc14237b5a25532d5808ac7ae787ca"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
