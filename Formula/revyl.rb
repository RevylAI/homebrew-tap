class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.73"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.73/revyl-darwin-arm64"
      sha256 "9ce08db9b6f0f9755684ac2ea17905dc48c88a70743973a3ff40a89c45c3d2b4"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.73/revyl-darwin-amd64"
      sha256 "97a1f5481bcce80ac47119cf16b333851737ab626e4516fd0feeea50c368f5d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.73/revyl-linux-arm64"
      sha256 "38583dfa9d38ddd50e6ae77e88c6219629b76770de9810e4fc03c487f4f0bf58"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.73/revyl-linux-amd64"
      sha256 "e3e0bdcda351ca7df11b3601b10d8c3c4129a787953c0431289dc5d1c6326365"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
