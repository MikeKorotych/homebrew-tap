cask "zapas" do
  version "1.7"
  sha256 "ceb108a91edbf212ea2887bd5f155071d05ee93093db2fe206ab365df96eb1b2"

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
