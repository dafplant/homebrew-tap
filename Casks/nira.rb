cask "nira" do
  version "0.1.4"
  sha256 "340a25ae89b832b3dbeba7b6678870ae9ffc3f6a7f1d86b53f3de0e1623f3f5e"

  url "https://github.com/dafplant/Nira/releases/download/v#{version}/Nira-#{version}.dmg"
  name "Nira"
  desc "Native client for Jira Cloud boards"
  homepage "https://github.com/dafplant/Nira"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Nira.app"

  zap trash: "~/Library/Preferences/com.dafplant.nira.plist"
end
