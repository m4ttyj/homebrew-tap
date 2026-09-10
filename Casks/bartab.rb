cask "bartab" do
  version "1.0"
  sha256 "2c44112c8934cc8889d02f76d4929c0bbebcef360be2ca63d049279b9199dff3"

  url "https://github.com/m4ttyj/BarTab/releases/download/v#{version}/BarTab-#{version}.zip",
      verified: "github.com/m4ttyj/BarTab/"
  name "BarTab"
  desc "Native interface for managing Homebrew packages"
  homepage "https://github.com/m4ttyj/BarTab"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "BarTab.app"

  zap trash: [
    "~/Library/Application Support/BarTab",
    "~/Library/Preferences/co.damtech.bartab.plist",
    "~/Library/Saved Application State/co.damtech.bartab.savedState",
  ]
end
