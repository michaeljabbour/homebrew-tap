cask "theguard" do
  version "0.6.4"
  sha256 "d13b8e04337e94bd32886515475f6466b270179f0f819563975d0afb6e9c104e"

  url "https://github.com/michaeljabbour/theguard/releases/download/v#{version}/TheGuard-#{version}.dmg"
  name "TheGuard"
  desc "Shows what uses memory, who is watching and what AI agents are doing"
  homepage "https://michaeljabbour.github.io/theguard/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "TheGuard.app"

  # Asked to quit, it resumes every app it paused. TERM does the same if the terminal isn't allowed to ask.
  uninstall quit:   "io.github.michaeljabbour.theguard",
            signal: ["TERM", "io.github.michaeljabbour.theguard"]

  zap trash: [
    "~/.theguard-health",
    "~/Library/Application Support/TheGuard",
    "~/Library/Caches/io.github.michaeljabbour.theguard",
    "~/Library/HTTPStorages/io.github.michaeljabbour.theguard",
    "~/Library/Preferences/io.github.michaeljabbour.theguard.plist",
    "~/Library/Saved Application State/io.github.michaeljabbour.theguard.savedState",
  ]

  caveats <<~EOS
    If you connect AI agents to TheGuard, disconnect them in its settings
    before you uninstall it. Otherwise they keep looking for the app.
  EOS
end
