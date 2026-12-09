class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.191"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.191/revyl-darwin-arm64"
      sha256 "8ccdd4d3f4b48a40a3009f98976482108d78022e088f1b87e753490ff97e25b6"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.191/revyl-darwin-amd64"
      sha256 "87dc24b099e27790506eaaaaef15423c0d14ab477d528c2878016864023fa234"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.191/revyl-linux-arm64"
      sha256 "6b25ba6c7e315cfa436e24a5fb1989f0fa052e3af635d87f9e8d4f8fe6bf57ad"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.191/revyl-linux-amd64"
      sha256 "9ea76fe3800dcd27a87874663e1f08db07d20b98dd6075935c9efab3fe471621"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
