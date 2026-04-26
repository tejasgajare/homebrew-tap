class Basitop < Formula
  desc "Beautiful Apple Silicon performance monitor"
  homepage "https://github.com/tejasgajare/basitop"
  version "0.1.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/tejasgajare/basitop/releases/download/v#{version}/basitop-aarch64-apple-darwin.tar.gz"
  sha256 "c5e29b314c4936684426e0dc97372a42f0522c008beccd58952b4dcfccb5512a"

  def install
    bin.install "basitop"
  end

  test do
    assert_match "basitop", shell_output("#{bin}/basitop --help")
  end
end
