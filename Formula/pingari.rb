class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.94.0/pingari-macos.zip"
  version "0.94.0"
  sha256 "e8882dc4301c07c4b985620cce93e0131a02164751d826c02ac8eb2dd51d6755"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
