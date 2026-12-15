class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.95.0/pingari-macos.zip"
  version "0.95.0"
  sha256 "4f6a9b8a0b2da87660b23e5e9ab590fba7bf36ebe62ed4f33de712ae6dd3668f"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
