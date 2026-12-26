cask "copilot-model-bridge" do
  version "2.1.1"
  sha256 "0d0d6c9f2ecfc0846a06d94b181733400891a598674c6af7d2e8f1e267d37947"

  url "https://github.com/olohmann/copilot-model-bridge/releases/download/v#{version}/CopilotModelBridge-#{version}-arm64.dmg"
  name "Copilot Model Bridge"
  desc "Menu bar proxy for GitHub Copilot models (unofficial)"
  homepage "https://copilot-model-bridge.lohmann.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate
  depends_on formula: "gh"

  app "Copilot Model Bridge.app"

  uninstall quit: "io.lohmann.copilot-model-bridge"

  caveats <<~EOS
    Copilot Model Bridge uses your GitHub CLI login. Sign in with
      gh auth login
    or choose Sign In… in the app's menu.
  EOS

  zap trash: [
    "~/Library/Application Support/io.lohmann.copilot-model-bridge",
    "~/Library/Caches/io.lohmann.copilot-model-bridge",
    "~/Library/HTTPStorages/io.lohmann.copilot-model-bridge",
    "~/Library/Logs/CopilotModelBridge",
    "~/Library/Preferences/io.lohmann.copilot-model-bridge.plist",
  ]
end
