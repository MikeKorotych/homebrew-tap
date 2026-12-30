cask "lad" do
  version "0.1"
  sha256 "0a0508cef6ab5c20161b388488d69c0b464e2550a5e53479f8a9cee165096297"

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
