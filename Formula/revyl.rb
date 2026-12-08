class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.189"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.189/revyl-darwin-arm64"
      sha256 "924e0061345330d89733c45dbf93fbb8bde1812d1d6d9a5867a9773c8b5e5d1d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.189/revyl-darwin-amd64"
      sha256 "43b4a49e4ffe27cfad2edbbd09f6f4199f44066f37ea84d2c6c8535c3872f938"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.189/revyl-linux-arm64"
      sha256 "1cfa3045bae7bc9029e41c6f071c2d4b13aed00fb5d64c65bde2432cd1fe2712"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.189/revyl-linux-amd64"
      sha256 "c6ee7c99d06b8399ae7bae44e7f18542e46d451d3590a76bcd9edafb348c99fe"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
