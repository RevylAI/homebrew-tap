class Revyl < Formula
  desc "AI-powered mobile app testing CLI"
  homepage "https://revyl.ai"
  license "MIT"
  version "0.3.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.11/revyl-darwin-arm64"
      sha256 "5334e82da87d904260df76626ab62d15405ad8e5672c3b442dffd6bc94ac944e"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.11/revyl-darwin-amd64"
      sha256 "11e6c6182221982f70d8d65f24b759ff4104efb91e889804e85682d4a53192b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.11/revyl-linux-arm64"
      sha256 "421a821dc703f45b9cb8d213dd63de6976f96563757b13dfdc73be5240304958"
    else
      url "https://github.com/RevylAI/revyl-cli/releases/download/v0.3.11/revyl-linux-amd64"
      sha256 "190f38657077b2c00a08d30932de545790df4f93a65c8ae75e36e1c6a9d81add"
    end
  end

  def install
    bin.install Dir["revyl-*"].first => "revyl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revyl version")
  end
end
