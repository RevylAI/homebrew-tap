class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.31"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.31/revyl-darwin-arm64"
      sha256 "9772f7745f71094b75e6036248ddb654f4e1aa32089157f8c63da41234e21f29"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.31/revyl-darwin-amd64"
      sha256 "1f834edbb7f9097ce206b1cc46f92877db785abf5736863d1d4849d85f0d6932"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.31/revyl-linux-arm64"
      sha256 "7023798627474522278798057e1ff93aaeb5ec6e364f59fd670adee9671eb11f"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.31/revyl-linux-amd64"
      sha256 "7b64233a7c992c966c100e979f5cf1650315ee6ac4c151f1a552e798fb823e26"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
