class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.24"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.24/revyl-darwin-arm64"
      sha256 "caec0fb399f63950beb814fd35869272ce92626920d3b9d23b91e5f50a7cfc4a"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.24/revyl-darwin-amd64"
      sha256 "7c9b4b91c90d65bddefa2508fa915d781dd1cf90a323f72fd6b298503fe81756"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.24/revyl-linux-arm64"
      sha256 "e1f91980c74da8ec4130d2701ca84a4d24f19af703ca5f2d9da788874d1994f0"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.24/revyl-linux-amd64"
      sha256 "95d9365185a4eaeb59f9b1d33e46343c256335349ef8081e938b6a9f62dd3469"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
