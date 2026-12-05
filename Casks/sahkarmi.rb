cask "sahkarmi" do
  arch arm: "arm64", intel: "x64"

  version "0.40.0"
  sha256 arm:   "f24565057255ece4e32c69779984eab6f0454804aee9aaea1e5d2c34098656d3",
         intel: "e45a26094684dfc4d8689b5cd31f14e3bcd850318984222fa4ae639c31956be3"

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
