cask "dynamicmac" do
  version "1.0.0"
  sha256 "729e45b6af14c65df946be332794f37829a6d700a0ec70285d3ced25024b01f9"

  url "https://github.com/sh-arman/DynamicMac/releases/download/v#{version}/DynamicMac-#{version}.dmg"
  name "DynamicMac"
  desc "Dynamic Island with clipboard history, file tray, calendar, mail and notes"
  homepage "https://github.com/sh-arman/DynamicMac"

  depends_on macos: :sonoma

  app "DynamicMac.app"

  uninstall quit: "io.github.sh-arman.DynamicMac"

  zap trash: "~/Library/Containers/io.github.sh-arman.DynamicMac"

  caveats <<~EOS
    DynamicMac is free and not notarized by Apple, so macOS stops it the first time.
    Open it once and press Done. Then press Open Anyway in System Settings,
    Privacy & Security.
  EOS
end
