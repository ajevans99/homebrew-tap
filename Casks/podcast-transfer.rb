# frozen_string_literal: true

cask "podcast-transfer" do
  version "2.0.1"
  sha256 "a32b3b7d6901a127e7692b67b02716196139ec48a5d312d52cfbc960d25d6ae5"

  url "https://github.com/ajevans99/podcast-transfer/releases/download/v#{version}/PodcastTransfer.dmg"
  name "Podcast Transfer"
  desc "Copy downloaded podcast episodes to MP3 players, drives, and folders"
  homepage "https://github.com/ajevans99/podcast-transfer"

  depends_on macos: :sonoma

  app "Podcast Transfer.app"

  zap trash: [
    "~/Library/Application Support/podcast-transfer",
    "~/Library/Caches/us.atlasapps.podcasttransfer",
    "~/Library/HTTPStorages/us.atlasapps.podcasttransfer",
    "~/Library/Preferences/us.atlasapps.podcasttransfer.plist",
    "~/Library/Saved Application State/us.atlasapps.podcasttransfer.savedState",
  ]
end
