class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.13/revyl-darwin-arm64"
      sha256 "b45956926bcd4b90105da5416afd753d209861901b0475a2a3e3f486d0dd492d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.13/revyl-darwin-amd64"
      sha256 "574c730e6fc4de502aa9a54729203a66b9e4e1388b3726f20a66e3b71f283af0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.13/revyl-linux-arm64"
      sha256 "aeca049668fe6ca2027ae31a7227eb0c3ad7206790a5fe29fca051d8a9d9ac08"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.13/revyl-linux-amd64"
      sha256 "1b0b9bbef7e84e4b0929e3ace5f8270b79888d707f276e5508cf9eecd7f05603"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
