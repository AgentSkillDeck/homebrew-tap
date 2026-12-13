cask "perch" do
  arch arm: "arm64", intel: "x64"

  version "0.1.18"
  sha256 arm:   "d30fc339eec1bfa4f8bab7aa7bde8d42ad311c557da2e5a15045fbe554e52fd9",
         intel: "318915636ac74a4c5a1119b51aa23d158bdd4d709494ef462e647e2f60f4dea8"

  url "https://github.com/AgentSkillDeck/perch/releases/download/v#{version}/Perch-#{version}-mac-#{arch}.dmg"
  name "Perch"
  desc "Desktop pet that reacts to your coding agents"
  homepage "https://agentskilldeck.github.io/perch/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Perch.app"

  zap trash: [
    "~/Library/Application Support/Perch",
    "~/Library/Caches/dev.jkl404.perch",
    "~/Library/Caches/dev.jkl404.perch.ShipIt",
    "~/Library/Caches/perch-updater",
    "~/Library/Logs/Perch",
    "~/Library/Preferences/dev.jkl404.perch.plist",
    "~/Library/Saved Application State/dev.jkl404.perch.savedState",
  ]
end
