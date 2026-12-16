cask "picnic" do
  version "0.0.8"
  sha256 "e57dd3567ba77d46cc1c40ced53636f580f15d550a84b4814b2594232579f450"

  url "https://github.com/LighghtEeloo/picnic/releases/download/v#{version}/Picnic-#{version}.zip"
  name "Picnic"
  desc "Companion reader for printed Japanese manga"
  homepage "https://github.com/LighghtEeloo/picnic"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Picnic.app"

  uninstall quit: "io.github.lighghteeloo.picnic"

  zap trash: [
    "~/Library/Application Support/Picnic",
    "~/Library/Caches/Picnic",
    "~/Library/Preferences/io.github.lighghteeloo.picnic.plist",
    "~/Library/Saved Application State/io.github.lighghteeloo.picnic.savedState",
  ]
end
