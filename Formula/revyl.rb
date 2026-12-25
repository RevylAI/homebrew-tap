class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.103"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.103/revyl-darwin-arm64"
      sha256 "2f2e62110e3af3b2621354b7d4349c540c322a603cb1736adb6b3a0cc20f14df"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.103/revyl-darwin-amd64"
      sha256 "6714a39f113fe790d0240338d9c9fae8186fa18eef6480fae3f7cabe65e22c7d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.103/revyl-linux-arm64"
      sha256 "60809d062fe5119542aaa921078527afaef6f33578e1193b46d546f59c2f100a"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.103/revyl-linux-amd64"
      sha256 "1708c33a01004883a20b9c508314f67c232e04f779f0babdf31dd421dea7f923"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
