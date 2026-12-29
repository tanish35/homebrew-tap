cask "flipdue" do
  version "2.0.0"
  sha256 "8cf782a0bc432a50c73f499ef73314f057d37a554144c642ac79720381f362d7"

  url "https://github.com/tanish35/Flipdue/releases/download/v#{version}/Flipdue_#{version}_aarch64.dmg"
  name "Flipdue"
  desc "Tactile desk-calendar subscription & renewal tracker"
  homepage "https://flipdue.xyz"

  depends_on macos: :monterey

  app "Flipdue.app"

  caveats <<~EOS
    Flipdue is ad-hoc signed (not notarized with a paid Apple Developer ID).
    If macOS warns that the app cannot be opened, run:
      xattr -cr /Applications/Flipdue.app
  EOS

  zap trash: [
    "~/Library/Application Support/site.flipdue.desktop",
    "~/Library/Caches/site.flipdue.desktop",
    "~/Library/Preferences/site.flipdue.desktop.plist",
    "~/Library/WebKit/site.flipdue.desktop",
  ]
end
