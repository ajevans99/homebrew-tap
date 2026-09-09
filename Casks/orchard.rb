cask "orchard" do
  version "1.1.0"
  sha256 "1a12cc186afd389eb04c4368df9c561f2a63a4e297a07b0e3dfc939a749f0c52"

  url "https://github.com/ajevans99/orchard/releases/download/v#{version}/Orchard-v#{version}-macOS.zip"
  name "Orchard"
  desc "Name, color, and focus windows across macOS applications"
  homepage "https://github.com/ajevans99/orchard"

  depends_on macos: ">= :sonoma"

  app "Orchard.app"
  binary "orchard"
end
