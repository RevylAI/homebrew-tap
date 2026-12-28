class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.125"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.125/revyl-darwin-arm64"
      sha256 "070e3f636c36ccd4da6a33ba668dd4d66bae078774513bfab8ef93c5bf16f8fc"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.125/revyl-darwin-amd64"
      sha256 "c71283dcc575709f8927a180dcf5d0bcb022e6ab4572c4177fefea391d8d76ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.125/revyl-linux-arm64"
      sha256 "a2058b8c27eca82457576321c1755fd65d4b8115377874bdfcb0d0b44e3e335c"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.125/revyl-linux-amd64"
      sha256 "ce2628639fd79c6ed90217de1fd9d6caf0a58d7e8c43e40af272b64e3b897cad"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
