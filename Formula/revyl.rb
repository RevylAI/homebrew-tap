class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.159"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.159/revyl-darwin-arm64"
      sha256 "4acc49b54aebe577973993209db1435d8c857487fefaa03264e9a540d73c4a27"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.159/revyl-darwin-amd64"
      sha256 "5f91f7d9748cd9f1bb1bdf29c63bc7d859f507a5210d02e5273d57ca4fd2720a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.159/revyl-linux-arm64"
      sha256 "808e612d486771e907c72ca5d0b19fdf0ec82a9f1fe0a2a97e2e0dde7f0bbb9a"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.159/revyl-linux-amd64"
      sha256 "b1693e4fb549add27f59a4588ebd26eb106f32cca7f248424d430349aa254d69"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
