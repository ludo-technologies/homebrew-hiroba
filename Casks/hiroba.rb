cask "hiroba" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.1"
  sha256 arm:   "4be0bece1077c500626a46490957103e6edd41c8e61d0b2c7861372667a8ed44",
         intel: "3d4fb720b01589d7a64eea4396dcc0ce87e24f273a0f823a4925f2af26512649"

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
