cask "per-window-ime" do
  version "0.1.4"
  sha256 "e8625f93df22fb2d98c1a0f3e1c7155e65a1e41a914a0d8966746c436a99ff3b"

  url "https://github.com/LighghtEeloo/per-window-ime/releases/download/v#{version}/PerWindowIME-#{version}.zip"
  name "Per Window IME"
  desc "Remember the keyboard input source for each window"
  homepage "https://github.com/LighghtEeloo/per-window-ime"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Per Window IME.app"

  uninstall quit: "dev.miorin.PerWindowIME"

  zap trash: "~/Library/Preferences/dev.miorin.PerWindowIME.plist"
end
