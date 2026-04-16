class CoOrigin < Formula
  desc "Screenshot memory CLI — scan, summarize, and organize your screenshots"
  homepage "https://co-origin.com"
  url "https://github.com/jpates1/co-origin/releases/download/v0.1.0/co-origin-v0.1.0-macos.tar.gz"
  sha256 "3b368c049c819194b79ac6872431ddcb60404575926282d3fd02c673bd66710d"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  def install
    bin.install "co-origin"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/co-origin --version")
  end
end
