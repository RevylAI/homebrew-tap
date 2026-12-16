class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.43"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.43/revyl-darwin-arm64"
      sha256 "c72a6b823a3a2f5e750b4e26464f487a104d674a5889a89524e6c96568d5fb10"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.43/revyl-darwin-amd64"
      sha256 "c9108397b601bb1bb5c7308303ebd4e32e6e8ee37830da98ebf333ba8f983b6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.43/revyl-linux-arm64"
      sha256 "8130da4451ea4ed0772a7ddc9ea7c4d5f6de5c51c29af4f667b55454ce703fc2"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.43/revyl-linux-amd64"
      sha256 "218fee2739b42d5c7f63d0dde9c545406627892c3df59a3d5506db3cf2854463"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
