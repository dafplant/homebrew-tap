cask "nira" do
  version "0.1.0"
  sha256 "453c07c6016e4839aa4cb1df8428c2c32073ceed3905160a2e0391325ffa2408"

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
