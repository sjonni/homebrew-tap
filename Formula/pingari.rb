class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.96.0/pingari-macos.zip"
  version "0.96.0"
  sha256 "2fcbcad83ac2db7d876c2759ddebe275f8ad8a0d300de5ff871c16e169f43f40"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
