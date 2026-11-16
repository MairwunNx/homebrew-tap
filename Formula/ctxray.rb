# ctxray's release workflow writes this file from the release's SHA256SUMS.
class Ctxray < Formula
  desc "X-ray for agent harnesses: see and test what your coding agent loads"
  homepage "https://github.com/MairwunNx/ctxray"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.1.0/ctxray-darwin-arm64.tar.gz"
      sha256 "df8edcc5b49177888c7b6e45378f061eaa2105e6d9be66e4803570596f64852f"
    end
    on_intel do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.1.0/ctxray-darwin-x64.tar.gz"
      sha256 "80b40a036b0486fc97874241d7611ade1837cdf3cd54c545187e1519761c5397"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.1.0/ctxray-linux-arm64.tar.gz"
      sha256 "917f346c2474a8b503e268414ba7aeca7f014596a29c4e8b7efda956952a209b"
    end
    on_intel do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.1.0/ctxray-linux-x64.tar.gz"
      sha256 "8aaa59fe3859190b1379205b9fb7161e28000adedad74024272f61727e5a3a2c"
    end
  end

  def install
    bin.install "ctxray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctxray --version")
  end
end
