cask "flipdue" do
  version "2.1.0"
  sha256 "65408a4a156b7e388b92b5f8c7d1fbeb7267851c8075715eae1cbfa223b302c4"

  url "https://github.com/tanish35/Flipdue/releases/download/v#{version}/Flipdue.dmg"
  name "Flipdue"
  desc "Tactile desk-calendar subscription & renewal tracker"
  homepage "https://flipdue.xyz"

  auto_updates true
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
