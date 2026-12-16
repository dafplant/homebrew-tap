cask "nira" do
  version "0.1.3"
  sha256 "908c33a8af2eab9a53b24c7951172fe661cbd47b929c28edba01634fc8ef308d"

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
