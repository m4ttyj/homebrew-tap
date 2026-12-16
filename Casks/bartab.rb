cask "bartab" do
  version "1.5"
  sha256 "b309cb728cbb6d3a60c978c306f50d0fda1f816038c4d6fb7737f3c73d2549d7"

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
