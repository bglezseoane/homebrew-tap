cask "safari-router" do
  version "0.1.1"
  sha256 "2dfe09a8acdceceb6d003ea89bd026f55da8a185d29a49ddd245845845b36ff4"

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
