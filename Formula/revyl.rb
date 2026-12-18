class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.55"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.55/revyl-darwin-arm64"
      sha256 "585ac0c85297d4ee6dc0c71005caca3df3fc45afde47c735d49bb8cab5fad3d5"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.55/revyl-darwin-amd64"
      sha256 "d162a3d1248331b3f811054a26c5075502457e6144be170e45eebd978c59856a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.55/revyl-linux-arm64"
      sha256 "aa7b0c5b3b2c201104751c6af36ec7971e5468f592bee92c44275235cdea86fb"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.55/revyl-linux-amd64"
      sha256 "7f3d9832dd274d8c5d482469fdee978bd6065a2f12a74e6dc834afdf14dad325"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
