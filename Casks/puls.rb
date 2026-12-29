cask "puls" do
  version "1.3.1"
  sha256 "5d0e5d9bf72239e875a8fbc3580ea4a484ea15fe12c1087eb4764131dcd65003"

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
