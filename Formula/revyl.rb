class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.213"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.213/revyl-darwin-arm64"
      sha256 "6f49d3cd97445735d4ef9b67155e2d4049f7192da8125f446c9fbb26ecb81045"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.213/revyl-darwin-amd64"
      sha256 "fc48952569f3e2dd2d180c3ccff0304afd509eecd3dfa7dc00262fade217cc01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.213/revyl-linux-arm64"
      sha256 "2bd2e6f73094970faa006aca31f540aa9e7157286c9e57799703fd7e2a7deca3"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.213/revyl-linux-amd64"
      sha256 "a470f90757b82bd20069898214f13f461c0c52798f26d3ea8967286012e0b019"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
