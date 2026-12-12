cask "ramal" do
  version "0.3.0"
  sha256 "e32734b34db513ee7e4b4ef81b0c28ba9cb47350a43aa9309f6188e1f536310e"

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
