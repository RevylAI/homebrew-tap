class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.46"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.46/revyl-darwin-arm64"
      sha256 "7d0e81b9a3f5b1be1b753eb877bae7c861b4bc179a966ff9bbc125ec760c75dd"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.46/revyl-darwin-amd64"
      sha256 "b1b507442168d9834d9cb09f84b8c141c83ac2b1d56723342bdd3215dab9c96d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.46/revyl-linux-arm64"
      sha256 "ed68f8ce50bbd3a960479189566ad253e05f0beb8fc5e208441a7465f1000b84"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.46/revyl-linux-amd64"
      sha256 "e693ee29f99c414ac8b61aaa3900675be75af344d02396694006e9b895eeeca1"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
