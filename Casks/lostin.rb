cask "lostin" do
  version "1.3.1"
  sha256 "6011224d3d2909a6ff07bce9cad6044453d00fe1a0e80ea1c1734c278bd30f56"

  url "https://apps.hien.design/app/lostin/Lostin-#{version}.dmg"
  name "Lostin"
  desc "Menu bar translator that replaces the selected text with its translation"
  homepage "https://apps.hien.design/app/lostin"

  livecheck do
    url "https://apps.hien.design/app/lostin/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Lostin.app"

  uninstall quit: "gauthierhien.Translate"

  # La clé DeepL reste dans le Trousseau : la supprimer dans Trousseaux d'accès.
  zap trash: [
    "~/Library/Caches/gauthierhien.Translate",
    "~/Library/HTTPStorages/gauthierhien.Translate",
    "~/Library/Preferences/gauthierhien.Translate.plist",
  ]
end
