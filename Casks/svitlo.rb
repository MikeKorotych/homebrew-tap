cask "svitlo" do
  version "1.1.1"
  sha256 "28f3664ba04f0739024aa0469a56f1d9fd11f45dbaff3e778cb7f86c4594c0f0"

  url "https://github.com/MikeKorotych/svitlo/releases/download/v#{version}/Svitlo-#{version}.dmg"
  name "Svitlo"
  name "Світло"
  desc "Power outage schedule of Ukraine in the menu bar and a widget"
  homepage "https://github.com/MikeKorotych/svitlo"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Svitlo.app"

  uninstall quit: "ua.korotych.svitlo"

  zap trash: [
    "~/Library/Application Scripts/ua.korotych.svitlo",
    "~/Library/Application Scripts/ua.korotych.svitlo.widget",
    "~/Library/Containers/ua.korotych.svitlo",
    "~/Library/Containers/ua.korotych.svitlo.widget",
    "~/Library/Group Containers/BC49CVRKN2.ua.korotych.svitlo.shared",
  ]
end
