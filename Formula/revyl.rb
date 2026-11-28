class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.104"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.104/revyl-darwin-arm64"
      sha256 "1714361ef8a981ad60ff55ab2cf00cb23ba57465e49c5b4ec386ee91b892695b"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.104/revyl-darwin-amd64"
      sha256 "bdfeb28aed16c7bededa476f9dd60fdb27fababf8efdf93ae03a26c84cda7291"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.104/revyl-linux-arm64"
      sha256 "4ee30f68efb179f830229de6853157ce8ed8a35532f8f461b3348958dd42bf02"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.104/revyl-linux-amd64"
      sha256 "00afcde74b76ffa0acea2c03c1ca544e3864571447dbdff0021ed5b4e67f4e72"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
