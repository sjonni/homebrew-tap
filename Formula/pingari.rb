class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.13.1/pingari-macos.zip"
  version "0.13.1"
  sha256 "eca656adcd50d080055dd17e45cdf122aa1a37c19cef43d77ecf0c9c3013e4d3"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
