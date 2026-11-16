cask "agentdeck" do
  version "0.1.5"
  sha256 "5783ac4638322bfd97dc554e5966474efd2925c7a84a1200bb3826e86120e9d8"

  url "https://github.com/jdk1021/agentdeck/releases/download/v#{version}/AgentDeck-#{version}-macos-arm64.zip"
  name "AgentDeck"
  desc "Usage limits, balances and accounts of AI coding agents in the menu bar"
  homepage "https://github.com/jdk1021/agentdeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentDeck.app"
  binary "#{appdir}/AgentDeck.app/Contents/MacOS/agentdeck"

  uninstall quit: "org.agentdeck.AgentDeck"

  # No zap stanza: ~/Library/Application Support/AgentDeck holds the homes (and sign-ins) of
  # additional accounts. Remove it by hand only if you no longer need them.

  caveats <<~EOS
    AgentDeck is ad-hoc signed and not notarized. On first launch open
    System Settings > Privacy & Security and choose "Open Anyway".
  EOS
end
