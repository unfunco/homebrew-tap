class Envpipe < Formula
  desc "Replace placeholders with environment variables"
  homepage "https://github.com/unfunco/envpipe"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/unfunco/envpipe/releases/download/v0.2.0/envpipe_darwin_amd64.tar.gz"
      sha256 "a833738caaa8d06052f4fda6d61a4abfd648190aaa45f1bdbe5428d9baf2f8a6"
    end

    on_arm do
      url "https://github.com/unfunco/envpipe/releases/download/v0.2.0/envpipe_darwin_arm64.tar.gz"
      sha256 "04f323c8482118459447a717453d2397b6ead47bb99cedac2974e5dcdeb798e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/unfunco/envpipe/releases/download/v0.2.0/envpipe_linux_amd64.tar.gz"
      sha256 "4747d2bc6f8f940c187c8988e021ef8bd5eec784e23ea1c828c3ea2b8a8f398f"
    end

    on_arm do
      url "https://github.com/unfunco/envpipe/releases/download/v0.2.0/envpipe_linux_arm64.tar.gz"
      sha256 "3d1ccc580c1b46569e8a7202ce3183ad11eb7fdb26aa3df1cd0750b594c48e1d"
    end
  end

  def install
    bin.install "envpipe"
  end

  test do
    ENV["ENVPIPE_TEST"] = "Homebrew"
    input = "Hello ${ENVPIPE_TEST}!\n${ENVPIPE_TEST|uppercase}\n$${ENVPIPE_TEST}\n"
    expected = "Hello Homebrew!\nHOMEBREW\n${ENVPIPE_TEST}\n"
    assert_equal expected, pipe_output("#{bin}/envpipe", input, 0)
  end
end
