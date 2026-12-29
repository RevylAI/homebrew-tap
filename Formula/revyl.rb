class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.130"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.130/revyl-darwin-arm64"
      sha256 "81434571e348e45b23b61e9e9259bdf7bcd21fd952221ee5c00869e52fadf948"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.130/revyl-darwin-amd64"
      sha256 "24446955448d55eed2fbdab152d08122ee659baa6554a9626d23dedade93093a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.130/revyl-linux-arm64"
      sha256 "acab6bacbc49245b389d516f35f8fbd12bc74b08c27bf894948fe7424b02a6c1"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.130/revyl-linux-amd64"
      sha256 "3cd9f524f7f341d3c4fdb5e1d062a15aa952ef4ba34cb472fa66a14fccf88a66"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
