cask "flipdue" do
  version "2.0.1"
  sha256 "127c75b5156d8ee7e4fad01bb4e26b0892ffff86041ded6a16af0c9fd900ee7d"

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
