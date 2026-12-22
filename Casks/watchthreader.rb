cask "watchthreader" do
  version "1.0.0"
  sha256 "7e83ff21ee99dcb261110c003d7062cf7e4232b2d2c3a12a3e8b3178eec3e810"

  url "https://github.com/111wad/WatchThreader/releases/download/v#{version}/WatchThreader-#{version}.dmg"
  name "WatchThreader"
  desc "Measures the power, CPU, GPU, memory and network use of one app"
  homepage "https://github.com/111wad/WatchThreader"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "WatchThreader.app"

  uninstall quit: "io.github.111wad.WatchThreader"

  zap trash: [
    "~/Library/Application Support/WatchThreader",
    "~/Library/Preferences/io.github.111wad.WatchThreader.plist",
  ]

  caveats <<~EOS
    WatchThreader is not notarized. Open it once, then go to
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
