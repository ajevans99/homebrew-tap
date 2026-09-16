cask "orchard" do
  version "1.1.1"
  sha256 "0c138334e19653ecfa45d4e77b07656bad0e52e98ff253eca5716e4d56684576"

  url "https://github.com/ajevans99/orchard/releases/download/v#{version}/Orchard-v#{version}-macOS.zip"
  name "Orchard"
  desc "Name, color, and focus windows across macOS applications"
  homepage "https://github.com/ajevans99/orchard"

  depends_on macos: ">= :sonoma"

  app "Orchard.app"
  binary "orchard"
end
