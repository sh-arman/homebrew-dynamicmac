cask "dynamicmac" do
  version "1.2.0"
  sha256 "72f0222b717b1802e2ae074f6c0c85042cb5beea908d45b38138a8dc02afca7c"

  url "https://github.com/sh-arman/DynamicMac/releases/download/v#{version}/DynamicMac.dmg"
  name "DynamicMac"
  desc "Dynamic Island with clipboard history, file tray, calendar, mail and notes"
  homepage "https://github.com/sh-arman/DynamicMac"

  depends_on macos: :sonoma

  app "DynamicMac.app"

  uninstall quit: "io.github.sh-arman.DynamicMac"

  zap script: {
        executable:   "/bin/sh",
        args:         [
          "-c",
          "while /usr/bin/security delete-generic-password -s 'DynamicMac Accounts'; do :; done >/dev/null 2>&1",
        ],
        must_succeed: false,
      },
      trash:  "~/Library/Containers/io.github.sh-arman.DynamicMac"

  caveats <<~EOS
    DynamicMac is free and not notarized by Apple, so macOS stops it the first time.
    Open it once and press Done, not the blue Move to Trash, which removes it.
    Then press Open Anyway in System Settings, Privacy & Security.
  EOS
end
