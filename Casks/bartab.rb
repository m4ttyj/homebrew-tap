cask "bartab" do
  version "1.2"
  sha256 "3c654a18c0a1f2130020b1a67dfe78c0a0cf9440891034944d57a0230b657eb5"

  url "https://github.com/m4ttyj/BarTab/releases/download/v#{version}/BarTab-#{version}.zip"
  name "BarTab"
  desc "Native interface for managing Homebrew packages"
  homepage "https://github.com/m4ttyj/BarTab"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "BarTab.app"

  zap trash: [
    "~/Library/Application Support/BarTab",
    "~/Library/Preferences/co.damtech.bartab.plist",
    "~/Library/Saved Application State/co.damtech.bartab.savedState",
  ]
end
