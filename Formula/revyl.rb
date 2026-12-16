class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.34"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.34/revyl-darwin-arm64"
      sha256 "6b0728552c06645e1d18f882f91335014bfe1021949d30286f63d1fd24464e06"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.34/revyl-darwin-amd64"
      sha256 "b818d3371060830e5fdb210273e8bc3824cd74cf0b843af7cbfbe4b3c1dc7955"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.34/revyl-linux-arm64"
      sha256 "c407bb94fd96d226d595d9e0d410bb60ff5f42be8ecd358aafe60cf8694382eb"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.34/revyl-linux-amd64"
      sha256 "36d531d274023ffd470d93b28300f82b9e4e97f49e259dcdc812481ee05e24c3"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
