cask "puls" do
  version "1.3.2"
  sha256 "e9f8b70037a66fdaf0206aefa5f33978349cd04323b04e4f39cc9c19100069c2"

  url "https://github.com/MikeKorotych/puls/releases/download/v#{version}/Puls-#{version}.dmg"
  name "Puls"
  desc "Menu bar app that shows which app is loading the computer"
  homepage "https://github.com/MikeKorotych/puls"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Puls.app"

  uninstall quit: "com.mikekorotych.puls"

  zap trash: [
    "~/Library/Caches/com.mikekorotych.puls",
    "~/Library/HTTPStorages/com.mikekorotych.puls",
    "~/Library/Preferences/com.mikekorotych.puls.plist",
  ]
end
