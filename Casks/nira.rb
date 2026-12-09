cask "nira" do
  version "1.0.0"
  sha256 "REPLACE_WITH_SHA256"

  url "https://github.com/dafplant/Nira/releases/download/v#{version}/Nira-#{version}.dmg"
  name "Nira"
  desc "Native macOS client for Jira Cloud boards"
  homepage "https://github.com/dafplant/Nira"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Nira.app"

  zap trash: "~/Library/Preferences/com.dafplant.nira.plist"
end
