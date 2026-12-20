cask "sahkarmi" do
  arch arm: "arm64", intel: "x64"

  version "0.42.1"
  sha256 arm:   "c41e0f77d6118334d1c26f104464b614341ce25367e56b03db383ab583174a41",
         intel: "b034653a6f54a44bcc71f04c7737b215d83110c77555e580f51834a707bb2585"

  url "https://github.com/ganguydhrubo/Sahkarmi/releases/download/v#{version}/Sahkarmi-#{version}-#{arch}.dmg",
      verified: "github.com/ganguydhrubo/Sahkarmi/"
  name "Sahkarmi"
  desc "Team of AI coworkers for any business"
  homepage "https://sahkarmi.site/"

  depends_on macos: ">= :monterey"

  app "Sahkarmi.app"

  # Sahkarmi is not notarised by Apple yet. Homebrew marks every download as quarantined and
  # macOS then holds back the first open. This takes that mark off Sahkarmi only, so the app
  # opens like any other. The file is still checked against the SHA-256 above.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Sahkarmi.app"]
  end

  zap trash: [
    "~/Library/Application Support/Sahkarmi",
    "~/Library/Preferences/in.sahkarmi.desktop.plist",
    "~/Library/Saved Application State/in.sahkarmi.desktop.savedState",
  ]
end
