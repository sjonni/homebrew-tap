class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.98.2/pingari-macos.zip"
  version "0.98.2"
  sha256 "527e9e17732ab72c284e08ab0bd7fb9dbf4c446a31450eaa11fd3aab57e6f41e"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
