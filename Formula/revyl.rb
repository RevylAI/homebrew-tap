class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.9/revyl-darwin-arm64"
      sha256 "f75e0a3079bff7af1e8eebd2600956c30225816132108bb22f831f96ad23f3a5"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.9/revyl-darwin-amd64"
      sha256 "545f73f068920a69c8d83e5c70d5a5adf3cefc0fcf755058bac89c668560537b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.9/revyl-linux-arm64"
      sha256 "d38696bca67a501fe2b4c09ab6aeb8a343597cca522e79661ed8839f65cf7233"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.9/revyl-linux-amd64"
      sha256 "db2bbe7073c6a30569dd7a05dd966f2cb061a3f75a5cffc103b8d1bfc5ced352"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
