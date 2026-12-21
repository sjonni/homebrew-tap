class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.98.3/pingari-macos.zip"
  version "0.98.3"
  sha256 "dc36c90acd02bc85ff3ee124a465d7553a2fa1a3a18bfbe7ce916a8009dd6319"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
