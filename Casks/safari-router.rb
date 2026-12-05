cask "safari-router" do
  version "0.1.2"
  sha256 "7413e434c017e611c85aaac221fdd1792ed9a0010c052bb8bd489e5946809160"

  url "https://github.com/bglezseoane/safari-router/releases/download/v#{version}/SafariRouter-#{version}.zip"
  name "Safari Router"
  desc "Opens each link in the Safari profile set by your rules"
  homepage "https://github.com/bglezseoane/safari-router"

  depends_on macos: :sonoma

  app "Safari Router.app"

  zap trash: [
    "~/.config/safari-router",
    "~/Library/Logs/SafariRouter.log",
  ]

  caveats <<~EOS
    Safari Router is not notarized by Apple, so macOS blocks its first launch.
    To allow it, either open System Settings > Privacy & Security and
    click "Open Anyway" after trying to launch it, or run:

      xattr -dr com.apple.quarantine "/Applications/Safari Router.app"

    Then open it once to set it as the default browser, grant Accessibility
    access and create an example rules file. After every upgrade, remove it
    from the Accessibility list and add it again.
  EOS
end
