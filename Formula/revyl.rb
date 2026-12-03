class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.150"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.150/revyl-darwin-arm64"
      sha256 "f741ddd5f8106d847cfd3a7b71d68dd4515ea6a46be37ce4ccb25273bf035751"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.150/revyl-darwin-amd64"
      sha256 "93f0d3a56cfd98831149a01ff3d81bb5b4fa43762c12610fa746c73697130ebe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.150/revyl-linux-arm64"
      sha256 "888a77641cd571d79c8e65156b2f8cd2b12e302468f97b448ac535f7a7ef6c1f"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.150/revyl-linux-amd64"
      sha256 "82c80796d335485fe94eed923ebb3cbed30499fb2374db5c8dcc542cc943a94f"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
