cask "touche" do
  version "1.0.1"
  sha256 "908900717f6c753ccdf2350dd260c4f9b9ab8ca4be0c68b839a1839b896106c8"

  url "https://apps.hien.design/app/touche/Touche-#{version}.dmg"
  name "Touche"
  desc "Global keyboard shortcuts for system actions"
  homepage "https://apps.hien.design/app/touche"

  livecheck do
    url "https://apps.hien.design/app/touche/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Touche.app"

  uninstall quit: "com.gauthierhien.Hotkeys"

  zap trash: [
    "~/Library/Application Support/com.gauthierhien.Hotkeys",
    "~/Library/Caches/com.gauthierhien.Hotkeys",
    "~/Library/HTTPStorages/com.gauthierhien.Hotkeys",
    "~/Library/Preferences/com.gauthierhien.Hotkeys.plist",
  ]
end
