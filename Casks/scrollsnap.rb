cask "scrollsnap" do
  version "3.3.0"
  sha256 "b8eeb8cb71781ae3515961daecc630ad63a8b3e6b4f8cde02b157c0c5b2e5bd6"

  url "https://github.com/Brkgng/ScrollSnap/releases/download/#{version}/ScrollSnap_#{version}.zip"
  name "ScrollSnap"
  desc "Capture and stitch scrolling screenshots"
  homepage "https://github.com/Brkgng/ScrollSnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ScrollSnap.app"

  uninstall quit: "com.berkergungor.ScrollSnap"

  zap trash: "~/Library/Containers/com.berkergungor.ScrollSnap"
end
