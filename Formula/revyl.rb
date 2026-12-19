class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.76"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.76/revyl-darwin-arm64"
      sha256 "4dfa4813c1621dcf4dfecbd33587bcc1cd7698f3cbbcc9ba005a01b09d210da8"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.76/revyl-darwin-amd64"
      sha256 "90f7f0ec8bc7902a408b3ec9ddb58ce5e3dd9dd67042b9f8d673957bf08f6045"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.76/revyl-linux-arm64"
      sha256 "fcb369f7d8b4a83ce8563af44df0bee9d8e9079a1a2dfb8b1a6a254b08215e45"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.76/revyl-linux-amd64"
      sha256 "7b80cb180c6c025b14e60f75d6913c9ad736d77eb9562b4fa191f36f5aaa295d"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
