cask "nira" do
  version "0.1.2"
  sha256 "3a3665a49ea8f3fbf36c5142b9208e0cafdf3358ef56d18b8609e01aac7bfbdc"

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
