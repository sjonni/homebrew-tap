class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.90.0/pingari-macos.zip"
  version "0.90.0"
  sha256 "4679de4e118ffd53239fd0623db567f1daaa53cbca22e6f2485ee1b01b76e686"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
