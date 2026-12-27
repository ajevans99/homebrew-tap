# frozen_string_literal: true

cask "bracket" do
  version "1.1.0"
  sha256 "4a00744e6a660a9439b99b0d3410976d57ca1abecc203b24741d963254d5cbf5"

  url "https://github.com/ajevans99/Bracket/releases/download/v#{version}/Bracket-#{version}.zip"
  name "Bracket"
  desc "View and edit JSON, and check it with JSON Schema"
  homepage "https://github.com/ajevans99/Bracket"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Bracket.app"

  zap trash: [
    "~/Library/Application Scripts/us.atlasapps.apps.bracket",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/us.atlasapps.apps.bracket.sfl*",
    "~/Library/Containers/us.atlasapps.apps.bracket",
    "~/Library/Saved Application State/us.atlasapps.apps.bracket.savedState",
  ]
end
