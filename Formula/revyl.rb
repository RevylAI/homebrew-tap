class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.75"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.75/revyl-darwin-arm64"
      sha256 "bfcf1d09860d82eae49e823271b8875f5f6b0262213f33fc2e26ebd754189260"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.75/revyl-darwin-amd64"
      sha256 "5d96d45f07784cf27d238507b345e7cf58f8082e5916e1f2c8e581517f6a4c12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.75/revyl-linux-arm64"
      sha256 "879b9986d984cd76e8892b66b9c3bd28a678cb4d4371edd988b0dfeb84827e74"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.75/revyl-linux-amd64"
      sha256 "9a1710968614dd85dd454d5f465f68a084ce82e1fb2e1235319d3b83c7c15f53"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
