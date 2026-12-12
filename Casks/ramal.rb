cask "ramal" do
  version "0.2.0"
  sha256 "f8b6db88096e5b45e31b13eedb79682cd359a528b2ad912e73c5eeab8cec653a"

  url "https://github.com/bglezseoane/ramal/releases/download/v#{version}/Ramal-#{version}.zip"
  name "Ramal"
  desc "Git client built around branches, across a catalog of repositories"
  homepage "https://github.com/bglezseoane/ramal"

  depends_on macos: :sonoma

  app "Ramal.app"
  binary "#{appdir}/Ramal.app/Contents/Resources/ramal"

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
