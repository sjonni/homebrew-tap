class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.98.0/pingari-macos.zip"
  version "0.98.0"
  sha256 "cc7032ef6906bc3acf4f9f3df56dff1e9b147df1fedc56b9afca32119b3d3f32"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
