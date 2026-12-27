class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.109"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.109/revyl-darwin-arm64"
      sha256 "4b668ef362449b6d91c71f9888506beb5396d35ceac4a387898005297505c2c4"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.109/revyl-darwin-amd64"
      sha256 "bcfd66d77a765fa24db8e000b1821b2d732f2dcfce4da33bcc1ae83bc495070d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.109/revyl-linux-arm64"
      sha256 "f5b18f955759cb5eab2866d773418b8577d7d1ad1105855a4b4e6a26554ba72d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.109/revyl-linux-amd64"
      sha256 "9d8b5dadac132a2254b406c85201aeba93bedd102915a425e3419c28ef93ee7d"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
