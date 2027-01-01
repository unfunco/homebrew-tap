class Please < Formula
  desc "Yet another YAML-driven task runner"
  homepage "https://github.com/unfunco/please"
  url "https://github.com/unfunco/please/releases/download/v0.1.0/please_darwin_arm64.tar.gz"
  sha256 "32c43cfd6c4d7f49f0f274098e59c5ead8cc543efee728e9878d674aa719076e"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/unfunco/please/releases/download/v0.1.0/please_linux_amd64.tar.gz"
      sha256 "58a7c6de7a76795f7cb419a0023ed40c31ecd05afdcc57874a43adeca1e6a975"
    end

    on_arm do
      url "https://github.com/unfunco/please/releases/download/v0.1.0/please_linux_arm64.tar.gz"
      sha256 "c12f90103da6b60beeb4e0c372ac3c2cbe7d03f988c1eb9a676d6258e5b16630"
    end
  end

  def install
    bin.install "please"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/please --version")
  end
end
