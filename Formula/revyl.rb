class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.59"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.59/revyl-darwin-arm64"
      sha256 "31f3244833f2a1834c572612192fba50a8043c158cc15b7fbaa5287ca69a93ec"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.59/revyl-darwin-amd64"
      sha256 "10e985cf157eafad8a5d49173b4cd4f3ad4bf7a6e761eab97f8c4229389d1ac5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.59/revyl-linux-arm64"
      sha256 "e7bc474e0f06fe2b70e76540d40528aaf8ec318970212b2cdeba05524e653699"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.59/revyl-linux-amd64"
      sha256 "3d18a8a0cdc2d0e9d739df1d858c9f4a2f4590c1ebfbbba5850a8f2cff6b3174"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
