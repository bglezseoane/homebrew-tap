cask "ramal" do
  version "0.1.0"
  sha256 "4770f5bec7dcc8bfa3b3b8b9639d9169db2481f32cc4dc7de83d24c9f17280c3"

  url "https://github.com/bglezseoane/ramal/releases/download/v#{version}/Ramal-#{version}.zip"
  name "Ramal"
  desc "Git client built around branches, across a catalog of repositories"
  homepage "https://github.com/bglezseoane/ramal"

  depends_on macos: :sonoma

  app "Ramal.app"

  zap trash: [
    "~/Library/Preferences/es.glezseoane.ramal.plist",
    "~/Library/Saved Application State/es.glezseoane.ramal.savedState",
  ]

  caveats <<~EOS
    Ramal is not notarized by Apple, so macOS blocks its first launch.
    To allow it, either open System Settings > Privacy & Security and
    click "Open Anyway" after trying to launch it, or run:

      xattr -dr com.apple.quarantine /Applications/Ramal.app
  EOS
end
