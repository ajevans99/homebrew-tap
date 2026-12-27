# frozen_string_literal: true

cask "tablet" do
  version "1.0.0"
  sha256 "c236dfc880170fa4316ff56797701764fb394124fc839da27218aca06210b415"

  url "https://github.com/ajevans99/Tablet/releases/download/v#{version}/Tablet-#{version}.zip"
  name "Tablet"
  desc "Browse and query SQLite databases"
  homepage "https://github.com/ajevans99/Tablet"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Tablet.app"

  zap trash: [
    "~/Library/Application Scripts/us.atlasapps.apps.tablet",
    "~/Library/Application Scripts/us.atlasapps.apps.tablet.QuickLook",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/us.atlasapps.apps.tablet.sfl*",
    "~/Library/Containers/us.atlasapps.apps.tablet",
    "~/Library/Containers/us.atlasapps.apps.tablet.QuickLook",
    "~/Library/Saved Application State/us.atlasapps.apps.tablet.savedState",
  ]
end
