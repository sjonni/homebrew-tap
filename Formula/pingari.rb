class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.13.0/pingari-macos.zip"
  version "0.13.0"
  sha256 "2186f4a4672bee3511cdcc84c7a092e658221916cfa6cdfd9a308772f9960635"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
