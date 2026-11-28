cask "sahkarmi" do
  arch arm: "arm64", intel: "x64"

  version "0.37.0"
  sha256 arm:   "ad957eb60a268902d63fdc3c66fbbb4c14f7382f1ae06d49ee90caa976ae7243",
         intel: "d3bc5aae4157afd332ecd2ea42410f900d94fdcdc37ccae7b459a28724fcf44d"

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
