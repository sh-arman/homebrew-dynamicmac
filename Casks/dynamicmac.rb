cask "dynamicmac" do
  version "1.1.2"
  sha256 "858b06cb10dbcafc130f992010ff1cf8eb4bb586329956a79d0545a4448b37c1"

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
