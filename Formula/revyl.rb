class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.133"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.133/revyl-darwin-arm64"
      sha256 "cf4d22acd3acc2b1d7ff1364b738b9fa099bf6b4b3cf59b3bf3faa837a83a840"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.133/revyl-darwin-amd64"
      sha256 "087a855bf625ce0753934aade81227096370cfe479ce90420d9f9870a90483d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.133/revyl-linux-arm64"
      sha256 "26e75cd62f4ea4b864ec7783bbdc87563c3bb363f8198be444b1e77a5c937c08"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.133/revyl-linux-amd64"
      sha256 "116dc3e76058c82b5124e87fdc543bad9f6ffc78fd3a26826f9b5088ef3d49c5"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
