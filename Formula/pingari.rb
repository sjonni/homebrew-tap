class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.97.0/pingari-macos.zip"
  version "0.97.0"
  sha256 "c6174fc4e5c9b16dfc390b6f2b8ef726467ddb1a7d1e262cd19a1364e8946509"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
