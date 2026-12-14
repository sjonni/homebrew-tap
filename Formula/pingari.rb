class Pingari < Formula
  desc "Watch a network and get alerted when a device stops responding"
  homepage "https://github.com/sjonni/homebrew-tap"
  url "https://github.com/sjonni/homebrew-tap/releases/download/v0.93.0/pingari-macos.zip"
  version "0.93.0"
  sha256 "bd2ac697d2ae1482f41fc20c63c4f4fc23b7cae993df347709f5b15aa58c1eb9"

  depends_on :macos

  def install
    bin.install "pingari"
  end

  test do
    assert_match "pingari v#{version}", shell_output("#{bin}/pingari --version")
  end
end
