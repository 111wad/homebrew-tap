cask "slumber" do
  version "1.2.0"
  sha256 "2c32f87d8c37c0a788508a97e869546010da27034c5952573423cb3bcfb019b8"

  url "https://github.com/111wad/slumber/releases/download/v#{version}/Slumber-#{version}.dmg"
  name "Slumber"
  desc "Controller-first hub for the living room"
  homepage "https://github.com/111wad/slumber"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "slumber.app"

  uninstall quit: "com.alvarowadpersonalteam.slumber"

  zap trash: [
    "~/Library/Application Support/Slumber",
    "~/Library/Logs/Slumber",
    "~/Library/Preferences/com.alvarowadpersonalteam.slumber.plist",
  ]

  caveats <<~EOS
    Slumber is not notarized. Open it once, then go to
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
