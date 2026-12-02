cask "anverso" do
  version "1.0.1"
  sha256 "cd234d5ca2883676d859f7b779da13a208ac5586b1c175838f0cf7afaa4b4995"

  url "https://github.com/bglezseoane/anverso/releases/download/v#{version}/Anverso-#{version}.zip"
  name "Anverso"
  desc "Turn two photos of an ID card into a one-page A4 PDF"
  homepage "https://github.com/bglezseoane/anverso"

  depends_on macos: :sonoma

  app "Anverso.app"

  zap trash: "~/Library/Saved Application State/es.glezseoane.anverso.savedState"

  caveats <<~EOS
    Anverso is not notarized by Apple, so macOS blocks its first launch.
    To allow it, either open System Settings > Privacy & Security and
    click "Open Anyway" after trying to launch it, or run:

      xattr -dr com.apple.quarantine /Applications/Anverso.app
  EOS
end
