class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.33"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.33/revyl-darwin-arm64"
      sha256 "9606f1e07586c98a6747ee3c2fab5300bf6f8ffd1ea49bf00f094d6e2d2c582e"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.33/revyl-darwin-amd64"
      sha256 "b5346df8f6062d4639dc649b79ad0ea3cb7104023478928e59f38ae8ad6e8035"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.33/revyl-linux-arm64"
      sha256 "4e355042d799f11e9ee35a0f3b483d6024810e08424f88297d8ade059954fec3"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.33/revyl-linux-amd64"
      sha256 "c74fc4d90114663ffb938e2ed229830f097a22d9809402123229c773be999c35"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
