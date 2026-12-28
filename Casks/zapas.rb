cask "zapas" do
  version "1.6.2"
  sha256 "d1432e711f05b1e9a4c84c35902105c6c542545d8ea67a3a85bd2cd1af29a2df"

  url "https://github.com/MikeKorotych/zapas/releases/download/v#{version}/Zapas-#{version}.dmg"
  name "Zapas"
  desc "Menu bar app that shows what is left of AI subscriptions and API credits"
  homepage "https://github.com/MikeKorotych/zapas"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Zapas.app"

  uninstall quit: "com.mikekorotych.zapas"

  zap trash: [
    "~/Library/Application Support/Zapas",
    "~/Library/Caches/com.mikekorotych.zapas",
    "~/Library/HTTPStorages/com.mikekorotych.zapas",
    "~/Library/Preferences/com.mikekorotych.zapas.plist",
    "~/Library/WebKit/com.mikekorotych.zapas",
  ]
end
