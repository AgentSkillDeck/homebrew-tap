cask "perch" do
  arch arm: "arm64", intel: "x64"

  version "0.1.17"
  sha256 arm:   "bc522026d14076fc6e617904427df79cdc48af5c2d9436567f50e7fb9472291f",
         intel: "26586ae86460efb7f7a2294238fccf9bb73b2b8a538bde7e58c65efc6e824ad5"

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
