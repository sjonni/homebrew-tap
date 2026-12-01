class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.13.2/pingari-macos.zip"
  version "0.13.2"
  sha256 "3adb9d9d18c11b0fe5f7a4383b4158df91806171699004b7895f0f00900c7f0e"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
