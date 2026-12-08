class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.187"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.187/revyl-darwin-arm64"
      sha256 "4e7024b43135aa62a6af3725252a3be5db0867e8d34c1ed13c2ddd98b548a7b0"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.187/revyl-darwin-amd64"
      sha256 "dd61f378e29d03fc97626c473487febddd5871db343b29566549b9f8646186d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.187/revyl-linux-arm64"
      sha256 "306228a06919f1fff1315c70ad51449e023c9b8bc49f82ece401e080fb7d35d7"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.187/revyl-linux-amd64"
      sha256 "0c27c6c81afb2a0886fb88ddbac38d0838adb86f0196369402b36328b42bd5f7"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
