class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.120"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.120/revyl-darwin-arm64"
      sha256 "0a8c4e3ccf0b018b0283c92853d78b4636a09aa26288db5b1f841cf62ecfc910"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.120/revyl-darwin-amd64"
      sha256 "aee4ce03a1ee471d11a48a6d88ba6ada1713ae3d491d4596e92bab6ed1c59e37"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.120/revyl-linux-arm64"
      sha256 "bda62d6a28059f406872881439d08d9fce7188a3bb4b51e6da3145a9b6fcd5cf"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.120/revyl-linux-amd64"
      sha256 "4033a752b45e271744ee9dddf19ef34bf1dd06138452c69164b331685229327e"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
