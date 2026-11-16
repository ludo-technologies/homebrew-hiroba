cask "hiroba" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "b2565fa52fabe4296ed40fd61fbb1838e3fcaa59db01f9bdb165dfb54732662d",
         intel: "8a0242bb0139220f1ea7dc8a0a66719e131adfbab5fa6495b096701602162202"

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
