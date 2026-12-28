cask "puls" do
  version "1.2"
  sha256 "10b89f70ae05d0fb17dd2edfa3a806c40f4a3dfebf042a5c33cf903f6b66b4bc"

  url "https://github.com/MikeKorotych/puls/releases/download/v#{version}/Puls-#{version}.dmg"
  name "Puls"
  desc "Menu bar app that shows which app is loading the computer"
  homepage "https://github.com/MikeKorotych/puls"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Puls.app"

  uninstall quit: "com.mikekorotych.puls"

  zap trash: [
    "~/Library/Caches/com.mikekorotych.puls",
    "~/Library/HTTPStorages/com.mikekorotych.puls",
    "~/Library/Preferences/com.mikekorotych.puls.plist",
  ]
end
