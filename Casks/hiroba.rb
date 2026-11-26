cask "hiroba" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "a721b03ed690b1607731e10acdebc4968b8e29fbaee88e2f1f50f26eb013b131",
         intel: "0611c7580ae1b90183634ec031a7d499913774b5ab34b9a0a839e760e973a13a"

  url "https://github.com/ludo-technologies/hiroba/releases/download/v#{version}/Hiroba_#{version}_#{arch}.dmg"
  name "Hiroba"
  desc "Always-on presence app for remote teams"
  homepage "https://hirobaoffice.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Hiroba.app"

  zap trash: [
    "~/Library/Application Support/org.hiroba.app",
    "~/Library/Caches/org.hiroba.app",
    "~/Library/Preferences/org.hiroba.app.plist",
    "~/Library/Saved Application State/org.hiroba.app.savedState",
    "~/Library/WebKit/org.hiroba.app",
  ]
end
