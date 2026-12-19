class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.70"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.70/revyl-darwin-arm64"
      sha256 "0dda5b1235db72714c1d35d84cdc565ea0fa3438dcfa1d799c04ba430356bd18"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.70/revyl-darwin-amd64"
      sha256 "0112f834fd3542dbae543dbc2d7454b40b1d8b34b367533a89e0829db62edd97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.70/revyl-linux-arm64"
      sha256 "aca9c272f34345e2892aa714eb2bec651dcb4d68d8dd3f21b20d2f414a5f7992"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.70/revyl-linux-amd64"
      sha256 "be3b3daf0440778ad2eff29dd71b04d10d10c8ff66c87fe1bf28b7a93dab711f"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
