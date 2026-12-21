cask "netlens" do
  version "0.98.3"
  sha256 "f0703231d95185a2e97d3cee5b934efb798c4dd152af50c6b7b2a8540d8120f6"

  url "https://github.com/sjonni/homebrew-tap/releases/download/v#{version}/Netlens-#{version}.dmg"
  name "Netlens"
  desc "Survey and watch a local network: devices, switches, map and visits"
  homepage "https://github.com/sjonni/homebrew-tap"

  livecheck do
    url "https://raw.githubusercontent.com/sjonni/homebrew-tap/main/appcast/netlens.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Netlens.app"

  # The site library (saved sites and their visits) is in Application Support.
  # SNMP settings and phone alerts are pingari's Keychain items; zap leaves them.
  zap trash: [
    "~/Library/Application Support/is.4d.netlens",
    "~/Library/Caches/is.4d.netlens",
    "~/Library/HTTPStorages/is.4d.netlens",
    "~/Library/HTTPStorages/is.4d.netlens.binarycookies",
    "~/Library/Preferences/is.4d.netlens.plist",
    "~/Library/Saved Application State/is.4d.netlens.savedState",
    "~/Library/WebKit/is.4d.netlens",
  ]
end
