class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.173"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.173/revyl-darwin-arm64"
      sha256 "4bc4fe100a8dbff8e31b03e7511197bea695d4b335c8826ea19ca491b2c10097"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.173/revyl-darwin-amd64"
      sha256 "775cd2874b1580a3fa2f765a14c426a46388553c6c443cbd29d8dac4759939ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.173/revyl-linux-arm64"
      sha256 "9d024a923e01b6018f38eb3b31f5d95e8b1a11f5d0885988f9c7bae4d7a7ae13"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.173/revyl-linux-amd64"
      sha256 "95b216b2dca9700b2230538a3c920eab6d4fa346abe5fb67b8ba94c817aed7a8"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
