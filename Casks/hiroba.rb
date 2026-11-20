cask "hiroba" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "1003d87052dbe9d9b1a15c5e73d9399fee2cf134145fd802f706f5cdd238a108",
         intel: "411a13ea17274c33755d70f9bc0fc547ffdcf2c3e844b43a0ba3378caace60a9"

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
