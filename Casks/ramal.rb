cask "ramal" do
  version "0.4.0"
  sha256 "352b3e813a68d6f945072d3bbd6ba2c7a5daedd38e0177e3f29366498930fb13"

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
