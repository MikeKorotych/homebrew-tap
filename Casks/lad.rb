cask "lad" do
  version "0.2"
  sha256 "9a535d947f2a9cd81ca3dec84804877492ffccfa1152c33cdd2559ca3397d145"

  url "https://github.com/MikeKorotych/lad/releases/download/v#{version}/Lad-#{version}.dmg"
  name "Lad"
  desc "Menu bar mixer for apps and devices, with YouTube Music and trackpad gestures"
  homepage "https://github.com/MikeKorotych/lad"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Lad.app"

  uninstall quit: "com.mikekorotych.lad"

  zap trash: [
    "~/Library/Caches/com.mikekorotych.lad",
    "~/Library/HTTPStorages/com.mikekorotych.lad",
    "~/Library/Preferences/com.mikekorotych.lad.plist",
  ]
end
