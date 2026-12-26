cask "dynamicmac" do
  version "1.1.1"
  sha256 "b12ea689880f8062ed05a77005d3d58f3db9e1d035b8ecd559e361f2994ce7d1"

  url "https://github.com/sh-arman/DynamicMac/releases/download/v#{version}/DynamicMac-#{version}.dmg"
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
