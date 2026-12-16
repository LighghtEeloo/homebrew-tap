cask "picnic" do
  version "0.0.10"
  sha256 "a75cf454c3d0a76dea200aa6dd87971afda57f15ee49743a343aadccb664ea7d"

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
