cask "hiroba" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "30224788d9cf37594f6634e3b04410752d19678be63291942e5e38a9b12572df",
         intel: "28cbae27f733159a70449776be8d10ebbac04d64fe89f546c9b39adc8fcfbdbc"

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
