class CoOrigin < Formula
  desc "Screenshot memory CLI — scan, summarize, and organize your screenshots"
  homepage "https://co-origin.com"
  url "https://github.com/jpates1/co-origin/releases/download/v0.1.1/co-origin-v0.1.1-macos.tar.gz"
  sha256 "d8095feead46ee8515c6f3c2155d89e9b9c3224cacb870e2d6debc954bc097fc"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  def install
    bin.install "co-origin"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/co-origin --version")
  end
end
