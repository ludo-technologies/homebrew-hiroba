cask "hiroba" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "7baf3fa653ec7e8f382d699160aafbfae8f42fef6dfe68a2d1e74b772fba06c6",
         intel: "3f7836899b5d76304c8907bd9f4138c187a2e8b21b5b7bbac5420225edb68a6b"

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
