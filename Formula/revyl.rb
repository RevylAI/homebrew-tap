class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.115"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.115/revyl-darwin-arm64"
      sha256 "6a74262e333b7c2610d8713bf78a7c219769eda4462e28ae82a1da75e83d4b60"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.115/revyl-darwin-amd64"
      sha256 "1c3655ce60ec98a60b76b2c912dee0389938f44d980f0aa5302075f27cb75256"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.115/revyl-linux-arm64"
      sha256 "d277c0ec2dd07695af4d7324d2a1a5df52fc902a20baad990eeb030f421f56ad"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.115/revyl-linux-amd64"
      sha256 "21e30d7b803cc1320a5cb148f93d17b8d438920a2976df9651aae728e9794546"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
