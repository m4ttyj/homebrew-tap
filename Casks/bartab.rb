cask "bartab" do
  version "1.3"
  sha256 "a4f80a5e738123bc6b9fb477b2b8a1abe524f23e2dbd1c85a2d88cb48873d54c"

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
