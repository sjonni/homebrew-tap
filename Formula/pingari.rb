class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.14.0/pingari-macos.zip"
  version "0.14.0"
  sha256 "e818b7cd3e2ace63a96c68a0a9ebb822428a787e4023bfd51659671e75d6b1dd"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
