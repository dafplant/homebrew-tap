cask "nira" do
  version "0.1.1"
  sha256 "33408bd5c7bdaf5c1fc2a7a1f20f20d2179ee51fab59f570b703ac5ba63c3f42"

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
