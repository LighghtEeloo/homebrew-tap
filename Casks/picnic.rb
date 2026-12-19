cask "picnic" do
  version "0.0.11"
  sha256 "558b43c34614ffd30d9aaf8de31e8059666c57b293dedd8272eb477358a29523"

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
