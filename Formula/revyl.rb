class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.5/revyl-darwin-arm64"
      sha256 "bf5d70e6691cba55301c734f9b04e950d01a6b75529a8dbaa18ab5ca31232692"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.5/revyl-darwin-amd64"
      sha256 "8086b45605cbc46714412c036fae9ee83f66b34aae24797be201f5db976e096a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.5/revyl-linux-arm64"
      sha256 "80e6408ea80452df5a82a0d5e6b74e56490aabc88da2f3034d1d1731a00b9556"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.5/revyl-linux-amd64"
      sha256 "d9b490922c8f353e20a98d793c9dc6abe9acb8260bc9563227746d8bb3bbb027"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
