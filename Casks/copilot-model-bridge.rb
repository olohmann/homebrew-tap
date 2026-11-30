cask "copilot-model-bridge" do
  version "1.1.0"
  sha256 "c74f8f4be6c936471d3a04b4316be5ecbf33ddfc183fc69636011d33bc4f568b"

  url "https://github.com/olohmann/ghcp-sdk-oai-wrapper/releases/download/v#{version}/CopilotModelBridge-#{version}-arm64.dmg"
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

  app "Copilot Model Bridge.app"

  uninstall quit: "io.lohmann.copilot-model-bridge"

  zap trash: [
    "~/Library/Application Support/io.lohmann.copilot-model-bridge",
    "~/Library/Caches/io.lohmann.copilot-model-bridge",
    "~/Library/HTTPStorages/io.lohmann.copilot-model-bridge",
    "~/Library/Logs/CopilotModelBridge",
    "~/Library/Preferences/io.lohmann.copilot-model-bridge.plist",
  ]
end
