cask "picnic" do
  version "0.0.12"
  sha256 "b747a91253845b22391f894375ab1140f0af33612139b1e29d5fc2502d9464b1"

  url "https://github.com/LighghtEeloo/picnic/releases/download/v#{version}/Picnic-#{version}.zip"
  name "Picnic"
  desc "Companion reader for printed Japanese manga"
  homepage "https://github.com/LighghtEeloo/picnic"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Picnic.app"

  uninstall quit: "io.github.lighghteeloo.picnic"

  zap trash: [
    "~/Library/Application Support/Picnic",
    "~/Library/Caches/Picnic",
    "~/Library/Preferences/io.github.lighghteeloo.picnic.plist",
    "~/Library/Preferences/io.github.lighghteeloo.picnic.settings.plist",
    "~/Library/Saved Application State/io.github.lighghteeloo.picnic.savedState",
  ]
end
