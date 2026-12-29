cask "puls" do
  version "1.3"
  sha256 "1c1bcf6901fd6eca49aa4093806318cb22496d5c69671750026165eb2415ea31"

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
