cask "signal-tray" do
  version "3.3.1"
  sha256 "c3f316c4ff6083c8fb381d6da653a3aa24b50b5706abbbe306a52d8d60d16427"

  url "https://github.com/LighghtEeloo/signal-tray/releases/download/v#{version}/SignalTray-#{version}.zip"
  name "Signal Tray"
  desc "Unofficial menu bar companion for Signal Desktop"
  homepage "https://github.com/LighghtEeloo/signal-tray"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Signal Tray.app"

  uninstall quit: "local.signal-menu-bar-launcher"

  zap trash: "~/Library/Preferences/local.signal-menu-bar-launcher.plist"
end
