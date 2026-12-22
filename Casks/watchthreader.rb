cask "watchthreader" do
  version "1.0.1"
  sha256 "76f6f9f00102c8749fd9264c35755eab0e29c4ee8d6e9e7e523c66f41f968d2b"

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
