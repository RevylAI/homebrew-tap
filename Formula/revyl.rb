class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.154"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.154/revyl-darwin-arm64"
      sha256 "a377fada207649070116d4c4ddf468e288bdd1b265739f777f3e1ccf66092d79"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.154/revyl-darwin-amd64"
      sha256 "39b4ba501f596d9b3e8f9d3b80165f19a55929ca92ddc95fe53a580eed208a15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.154/revyl-linux-arm64"
      sha256 "537a3e1cd7608c7020abe3ddaf1f0f8c285e946e6f3da8e428ce4d58684ab821"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.154/revyl-linux-amd64"
      sha256 "20646b32d052a34d6acca5dae917f56eef5dac8f0c03c44b320ffe7b0d57c758"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
