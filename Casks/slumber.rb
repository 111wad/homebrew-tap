cask "slumber" do
  version "1.3.0"
  sha256 "77d5ccd942d01613202b4e2014d066b907d7920d46c1f10dc55116314ffd357f"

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
