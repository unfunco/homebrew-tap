require "utils/github/api"

# Downloads release assets from a private GitHub repository, authenticating with
# HOMEBREW_GITHUB_API_TOKEN or, when that is unset, the GitHub CLI login.
class GitHubPrivateReleaseDownloadStrategy < CurlDownloadStrategy
  def _curl_args(request_url = url)
    # Assets redirect to signed storage URLs, which must not receive the token.
    return super unless same_origin?(request_url, url)

    token = GitHub::API.credentials
    if token.blank?
      raise CurlDownloadStrategyError.new(
        url, "Run `gh auth login` or set HOMEBREW_GITHUB_API_TOKEN to download private releases."
      )
    end

    super + [
      "--header", "Accept: application/octet-stream",
      "--header", "Authorization: Bearer #{token}"
    ]
  end
end

class Please < Formula
  desc "Yet another YAML-driven task runner"
  homepage "https://github.com/unfunco/please"
  # The repository is private, so assets are only available by ID via the API.
  url "https://api.github.com/repos/unfunco/please/releases/assets/978753985",
      using: GitHubPrivateReleaseDownloadStrategy
  version "0.1.0"
  sha256 "32c43cfd6c4d7f49f0f274098e59c5ead8cc543efee728e9878d674aa719076e"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://api.github.com/repos/unfunco/please/releases/assets/978753982",
          using: GitHubPrivateReleaseDownloadStrategy
      sha256 "58a7c6de7a76795f7cb419a0023ed40c31ecd05afdcc57874a43adeca1e6a975"
    end

    on_arm do
      url "https://api.github.com/repos/unfunco/please/releases/assets/978753989",
          using: GitHubPrivateReleaseDownloadStrategy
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
