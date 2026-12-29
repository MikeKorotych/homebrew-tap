cask "svitlo" do
  version "1.2"
  sha256 "fcab4db9cdae59e0cc4e3dc30df93b3d6ce88b2675f01a06a427d8b905ccd2e8"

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
