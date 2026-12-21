class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.84"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.84/revyl-darwin-arm64"
      sha256 "32dc128bc8efe78bcb2537f1e7c91dcd292e9883279fac813740545da2474522"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.84/revyl-darwin-amd64"
      sha256 "0127ae8e0e0087ef29765e44c35ca946554eec0d593f673b7143fea32fff7e14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.84/revyl-linux-arm64"
      sha256 "2305870ec6c6d9df556ebf2f42b41e2f5b97ff747db1d5d235402108874f3eab"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.84/revyl-linux-amd64"
      sha256 "a948ea577fb27af60a8aa48d6f5801dabb8aea2a787773cc275dd9a530cc644b"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
