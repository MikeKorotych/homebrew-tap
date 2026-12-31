cask "puls" do
  version "1.3.3"
  sha256 "b2b77f14c33dcb80ecaa51a239dfc426a1d035de4eb274461ca4e161a8d15ae2"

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
