class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.35"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.35/revyl-darwin-arm64"
      sha256 "914fe3c9795fd16772bead4d43fdf42984ba9f677375200ea18a6da1b28e8216"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.35/revyl-darwin-amd64"
      sha256 "6a85e509aa2920aa86019016a12f74c036b508eb09094245fc8585d62830c757"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.35/revyl-linux-arm64"
      sha256 "ab94eaf8d7965c48e237a68c937fe9dc47a1713bfeb00280d992f37fc11f0435"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.35/revyl-linux-amd64"
      sha256 "a179e169e91293c9e848deed34eeb234a30788afc35ca48983a21a48bcc66903"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
