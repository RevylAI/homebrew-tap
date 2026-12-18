class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.62"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.62/revyl-darwin-arm64"
      sha256 "2a627090ae7fd3f78573b5e871a210ee5a314339401de6963901ce932e3dbd3b"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.62/revyl-darwin-amd64"
      sha256 "706011d7212ce7d8fa46213ad62c17e4182095d11ab6822cf1134ab7da24018d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.62/revyl-linux-arm64"
      sha256 "d65ec9e156e0ac419762d43deb66453d49f4a92b6269c2b8dcf74c99a2299fe8"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.62/revyl-linux-amd64"
      sha256 "03cdaef1c7f7292048cd98075a419ec0551625f715bb180d98fcb683a906a590"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
