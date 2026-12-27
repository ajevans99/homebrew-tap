# frozen_string_literal: true

cask "podcast-transfer" do
  version "2.0.0"
  sha256 "4e7b6d7ecf5a905ce5f9db57cf389bebb225688b2821a51eb1cde05370546740"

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
