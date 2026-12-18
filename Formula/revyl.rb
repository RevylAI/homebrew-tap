class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.63"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.63/revyl-darwin-arm64"
      sha256 "a25ae8f77f1e6c9979e4a0875cc227401889d1fb50d3da7a226a0f3534d7cff0"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.63/revyl-darwin-amd64"
      sha256 "ccd383f3af33352ed8d0000a1c9819ae9690c806993432af6ef5d5999529b665"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.63/revyl-linux-arm64"
      sha256 "c492f95ab40862ff210a4cd11ed1885c9fe2cf92b1994203911a748a0b9ce57d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.63/revyl-linux-amd64"
      sha256 "c8d4865e5adb2278eeb176b2f483ad2461cd206673469ceb086d43d3d19564ef"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
