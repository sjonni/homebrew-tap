class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v1.0.0/pingari-macos.zip"
  version "1.0.0"
  sha256 "b3b02f8f4ffb0532fcd300ca0ea4fdf5127bb7757a910d8210a5e54089fca61f"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
