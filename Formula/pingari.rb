class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.91.0/pingari-macos.zip"
  version "0.91.0"
  sha256 "b7e0a99e818a7c4ebacdbbc84c3df7bbb918d4785bc55ef880f5472bf6d5602e"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
