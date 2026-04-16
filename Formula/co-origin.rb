class CoOrigin < Formula
  desc "Screenshot memory CLI — scan, summarize, and organize your screenshots"
  homepage "https://co-origin.com"
  url "https://github.com/jpates1/co-origin.git",
      tag: "v0.1.0",
      revision: "e88ccbb"
  version "0.1.0"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  def install
    cd "cli" do
      system "swift", "build",
             "--configuration", "release",
             "--disable-sandbox"
      bin.install ".build/release/co-origin"
    end
  end

  test do
    assert_match "co-origin", shell_output("#{bin}/co-origin --version")
  end
end
