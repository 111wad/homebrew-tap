cask "slumber" do
  version "1.4.0"
  sha256 "1c765b611bab839ad92271b57e08416c7be51fb6bc2e3494a929b6df9d72eb47"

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
