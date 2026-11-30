class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.116"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.116/revyl-darwin-arm64"
      sha256 "61724dfb904157f840dfc85840466b24548bfdac9a5b9f6d096ae5aed9a74202"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.116/revyl-darwin-amd64"
      sha256 "9ef81b31ce095369742fddd1005cddfab5b8bb9cfde21ab212cdd5dd7ad70751"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.116/revyl-linux-arm64"
      sha256 "b2bf37994b0214ffae4c03c7bda3f40aa4b0a87dd7fb657634d4211ccde37802"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.116/revyl-linux-amd64"
      sha256 "301650de81fc4229e516272aa336d52ff01776d56dde3f1205948fbc63928920"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
