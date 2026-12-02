cask "anverso" do
  version "1.0.0"
  sha256 "a7f1741cc2f8ec0d3bbf1f680d3fada39037feb163b20cc08b79ae47a70ffec0"

  url "https://github.com/bglezseoane/anverso/releases/download/v#{version}/Anverso-#{version}.zip"
  name "Anverso"
  desc "Turn two photos of an ID card into a one-page A4 PDF"
  homepage "https://github.com/bglezseoane/anverso"

  depends_on macos: ">= :sonoma"

  app "Anverso.app"

  zap trash: "~/Library/Saved Application State/es.glezseoane.anverso.savedState"

  caveats <<~EOS
    Anverso is not notarized by Apple, so macOS blocks its first launch.
    To allow it, either open System Settings > Privacy & Security and
    click "Open Anyway" after trying to launch it, or run:

      xattr -dr com.apple.quarantine /Applications/Anverso.app
  EOS
end
