class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.208"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.208/revyl-darwin-arm64"
      sha256 "dd1185a42b110c9c6829cfdf105844667b60c6c0884f66c1dad52ee2bf908ab6"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.208/revyl-darwin-amd64"
      sha256 "b7e6095745337ff65071f132bd49e719b72bf41ac0b5791f064f4b753d415197"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.208/revyl-linux-arm64"
      sha256 "b2b33d0dbb2e8752d46be2f145a0a1d745803e599d33eff31edafa40a2dd954d"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.208/revyl-linux-amd64"
      sha256 "bb79cd7345f1e00ee14887ec98a5664800e7145addccd0be46f5ad53c883253e"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
