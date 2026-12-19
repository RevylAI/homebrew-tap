class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.69"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.69/revyl-darwin-arm64"
      sha256 "48da7a192d666c1a61d12e0207f3dca331ea947db32f0a3747f8d05890a8a9bc"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.69/revyl-darwin-amd64"
      sha256 "85212425bf868fbbbd9993cd2733033a1c2a03741fa1b85a11851fca72ea942c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.69/revyl-linux-arm64"
      sha256 "6b66cb2cf6254ae4dcb6b64760ac2abf7188366a88b48b6c810b92e18bfa6abc"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.69/revyl-linux-amd64"
      sha256 "744c15126cd2b345bf6ac50d7ecf5ebf15ed2b18c775f69a322dd169ef29354b"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
