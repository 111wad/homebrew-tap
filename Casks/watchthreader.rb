cask "watchthreader" do
  version "0.3.0"
  sha256 "58022e949c238d9133d0d3c878b6f1951a24c3abffd38bac972a72f8301ce6c1"

  url "https://github.com/111wad/WatchThreader/releases/download/v#{version}/WatchThreader-#{version}.dmg"
  name "WatchThreader"
  desc "Measures the power, CPU, GPU, memory and network use of one app"
  homepage "https://github.com/111wad/WatchThreader"

  livecheck do
    url :url
    strategy :github_latest
  end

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
