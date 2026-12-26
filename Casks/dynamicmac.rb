cask "dynamicmac" do
  version "1.1.0"
  sha256 "526ad9c4b2c695570752634e0a65c398bf7b8591d2d1dac00271091161550019"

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
