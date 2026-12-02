# ctxray's release workflow writes this file from the release's SHA256SUMS.
class Ctxray < Formula
  desc "X-ray for agent harnesses: see and test what your coding agent loads"
  homepage "https://github.com/MairwunNx/ctxray"
  version "0.99.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.99.0/ctxray-darwin-arm64.tar.gz"
      sha256 "de7dca4e7fb3e5bf376e314af391aa2e043857d20a21fdc95f74711242dc0052"
    end
    on_intel do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.99.0/ctxray-darwin-x64.tar.gz"
      sha256 "b1fff74e3e0f6d6497c19a5442c07df2c459f81acf3416d4272a1c3928925407"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.99.0/ctxray-linux-arm64.tar.gz"
      sha256 "e587188f4f0b0d48ab4c791845e5b339604bac435707160366606080f01cf2d8"
    end
    on_intel do
      url "https://github.com/MairwunNx/ctxray/releases/download/v0.99.0/ctxray-linux-x64.tar.gz"
      sha256 "ffb739b89c5ae778000a054f8e56fd02de584733eb8808697cbb9cfb0a81c120"
    end
  end

  def install
    bin.install "ctxray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctxray --version")
  end
end
