class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.207"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.207/revyl-darwin-arm64"
      sha256 "89350f6e17a5c68333bc893ef50fd8e07949b8327d26a69b985f311464a5e9e3"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.207/revyl-darwin-amd64"
      sha256 "80b987663af6bc1cfbfddb207adb4195b15dd9fd709c36ce9564aa61d1dfb8c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.207/revyl-linux-arm64"
      sha256 "7d2986d3cf8ea5c778cf01e3d8ddb8a5248e3f2e730047de31765b4d725a598c"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.207/revyl-linux-amd64"
      sha256 "c0d27ff10c386e13053acce8b9dd5958b97adccf410f9b8ff85269d542715a74"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
