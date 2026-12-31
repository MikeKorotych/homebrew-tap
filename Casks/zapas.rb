cask "zapas" do
  version "1.7.1"
  sha256 "8db6946d57b0179f0e06f9ce9c5defce26dd9e63387be7d342e9176f3bcd2de8"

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
