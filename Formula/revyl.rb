class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.77"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.77/revyl-darwin-arm64"
      sha256 "404f2db019e584bca32074cca0826d1f53b4cdd9f6176d68d3c7366024f2b24a"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.77/revyl-darwin-amd64"
      sha256 "635cb4bb45bc1768964b9b635618ffbfd9db9d3548ccfe663af0ce6687ed9891"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.77/revyl-linux-arm64"
      sha256 "0d44a9201520e5ad4e28cd2994dfa9e65fc2a90961a8637d60ee285543fff54d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.77/revyl-linux-amd64"
      sha256 "4268a61d21425745710dd614a612c015f463c15b01c523b70b837d0756f788ef"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
