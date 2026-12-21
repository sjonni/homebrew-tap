class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.99.0/pingari-macos.zip"
  version "0.99.0"
  sha256 "de9a9a54d3f69bcff86a123bd81663289eca2c5a974ec293489437224d1567a0"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
