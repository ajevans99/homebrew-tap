# frozen_string_literal: true

cask "orchard" do
  version "1.2.0"
  sha256 "fb547da0d20ecb2a76385fe264caeaa37dff0d8db06ef3dba6455588fd48c440"

  url "https://github.com/ajevans99/orchard/releases/download/v#{version}/Orchard-v#{version}-macOS.zip"
  name "Orchard"
  desc "Name, color, and focus windows across applications"
  homepage "https://github.com/ajevans99/orchard"

  depends_on macos: :sonoma

  app "Orchard.app"
  binary "orchard"
end
