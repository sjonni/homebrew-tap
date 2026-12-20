class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.98.1/pingari-macos.zip"
  version "0.98.1"
  sha256 "1d21a4b4cc786817593de1fb2d8fb997e9b99fc9b6c527b8f38d9c64f025801f"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
