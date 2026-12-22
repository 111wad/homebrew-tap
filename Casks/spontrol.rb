cask "spontrol" do
  version "1.2.1"
  sha256 "c8e6da6971625aafb13774f51a26e9396530025536747a9b8a63f40064b8573e"

  url "https://github.com/111wad/Spontrol/releases/download/v#{version}/Spontrol-#{version}.dmg"
  name "Spontrol"
  desc "Controller-first Spotify app for the TV"
  homepage "https://github.com/111wad/Spontrol"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Spontrol.app"

  uninstall quit: "com.alvarowadpersonalteam.spontrol"

  zap trash: [
    "~/Library/Application Support/Spontrol",
    "~/Library/Preferences/com.alvarowadpersonalteam.spontrol.plist",
  ]

  caveats <<~EOS
    Spontrol is not notarized. Open it once, then go to
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
