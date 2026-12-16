class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.36"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.36/revyl-darwin-arm64"
      sha256 "9b7857866e9a7c113f8e58cae5ae35eecb3fb5b6a34793204f694cbb3adb4d07"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.36/revyl-darwin-amd64"
      sha256 "f304d10baafaa36920d45ed9e2588bfe090e92bff60e6b322acd04d74fee8f6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.36/revyl-linux-arm64"
      sha256 "2c0f45b96dce8c626d1bf588a2f2b1e9e075de976bcad0518c81459a21854774"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.36/revyl-linux-amd64"
      sha256 "f803994d56bd052a036633ea86ebf0dacdf068bcfcd99d43aa48db488e5f4e6b"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
