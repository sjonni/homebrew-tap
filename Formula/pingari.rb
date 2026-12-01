class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.14.1/pingari-macos.zip"
  version "0.14.1"
  sha256 "e4b2beb32a881edf5f713dd6917b563cc47071b7b734387eb0be2adc1cab500c"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
