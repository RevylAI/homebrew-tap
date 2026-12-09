class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.2.200"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.200/revyl-darwin-arm64"
      sha256 "b34e1ad8c1d0b2b3ed2807af3af44c51dbeb7699dd1fe771d1ac0873d938511c"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.200/revyl-darwin-amd64"
      sha256 "f93fdbe08468b74d42ae69f109d56ce6d07b2985a5e1b8f2f5f3f60c95aa2048"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.200/revyl-linux-arm64"
      sha256 "6ebfa44e6d58eed55b67eef4e7c09641485143fd42d0a08c4acb38c3605255a7"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.2.200/revyl-linux-amd64"
      sha256 "93c44ca6cd1d955849203bcb5a08eb339ad4e6c979f6a1e6e4937123a7bc05eb"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
