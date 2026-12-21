class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.88"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.88/revyl-darwin-arm64"
      sha256 "b0f2a71910160925da19b5e27de8aa963fb7969698745b06b4069ef55a4b5c1c"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.88/revyl-darwin-amd64"
      sha256 "d1607222cad7ec5729e6c12c37851929b45c77701d51f1e9a455b31a73de10aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.88/revyl-linux-arm64"
      sha256 "85f4d46e653cf03505530f3c9b72377e53316906495bc68c71ff80fc193f85fe"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.88/revyl-linux-amd64"
      sha256 "fc724638083b99f8274a91908d30b14989fb0b268d930f5aede885ecd0ca209a"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
