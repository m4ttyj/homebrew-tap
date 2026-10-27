cask "bartab" do
  version "1.1"
  sha256 "455ce5d1cf42ac507b63c84c96fda48bf7273ce9bc0dbce2c6365c174f8f8386"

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
