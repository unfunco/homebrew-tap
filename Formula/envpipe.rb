class Envpipe < Formula
  desc "Replace placeholders with environment variables"
  homepage "https://github.com/unfunco/envpipe"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/unfunco/envpipe/releases/download/v0.3.0/envpipe_darwin_amd64.tar.gz"
      sha256 "9738964dd54a4cf0d9f1736ec83c77eccfa922b6979459a2c35c159e52b2cbed"
    end

    on_arm do
      url "https://github.com/unfunco/envpipe/releases/download/v0.3.0/envpipe_darwin_arm64.tar.gz"
      sha256 "62b807316c453b4f6e4c5301abc59effb0b53b658ea013324c107d1d3bb05e92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/unfunco/envpipe/releases/download/v0.3.0/envpipe_linux_amd64.tar.gz"
      sha256 "86b06e55533a2257903e1dc449d53f14a08295b0cdb047dabded6faf5859d702"
    end

    on_arm do
      url "https://github.com/unfunco/envpipe/releases/download/v0.3.0/envpipe_linux_arm64.tar.gz"
      sha256 "7c1c48195fc2ed29a07650a06ab394a1558eff54dd36b6a50afb8938e316bf41"
    end
  end

  def install
    bin.install "envpipe"
  end

  test do
    ENV["ENVPIPE_TEST"] = "Homebrew"
    input = "Hello ${ENVPIPE_TEST}!\n${ENVPIPE_TEST|upper}\n$${ENVPIPE_TEST}\n"
    expected = "Hello Homebrew!\nHOMEBREW\n${ENVPIPE_TEST}\n"
    assert_equal expected, pipe_output(bin/"envpipe", input, 0)
  end
end
