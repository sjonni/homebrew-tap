class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.15.0/pingari-macos.zip"
  version "0.15.0"
  sha256 "1afabccbb53122fe521f385614881c0ff2f49c5e5b29faf07a7443250256967b"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
