class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.51"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.51/revyl-darwin-arm64"
      sha256 "731525086467f9541c1afed738c9597dbb649a94ad974a70ce007e40463010a7"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.51/revyl-darwin-amd64"
      sha256 "f0fa9832c3945f91e552cddfc79ba5a04d603d636e42265fa355db96c1ce23d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.51/revyl-linux-arm64"
      sha256 "2f36c12146b00762a17dd42b93c10b0ea9b2a213203554309cf31e2357435f64"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.51/revyl-linux-amd64"
      sha256 "9495e1e15b8f927315b57c304c953b606ec7dee78fe039a9ae648d7aa60ef180"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
