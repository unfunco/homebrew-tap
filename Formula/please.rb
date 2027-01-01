class Please < Formula
  desc "Yet another YAML-driven task runner"
  homepage "https://github.com/unfunco/please"
  url "https://github.com/unfunco/please/releases/download/v0.2.0/please_darwin_arm64.tar.gz"
  sha256 "55545403de2088eb15b5d5ba57851092904f338768008baba47b0f5322450144"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/unfunco/please/releases/download/v0.2.0/please_linux_amd64.tar.gz"
      sha256 "8c510aab58c44883b69ad748fbbd0cc6c8fe2d6e2d9ebf7f9b1f406eef29f641"
    end

    on_arm do
      url "https://github.com/unfunco/please/releases/download/v0.2.0/please_linux_arm64.tar.gz"
      sha256 "46c7b5ab49513cca80bdab13e2e9b6fae8ba9b5aa853fdef4d22ed9ec04cefce"
    end
  end

  def install
    bin.install "please"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/please --version")
  end
end
