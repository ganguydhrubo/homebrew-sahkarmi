cask "sahkarmi" do
  arch arm: "arm64", intel: "x64"

  version "0.41.0"
  sha256 arm:   "60fadd6d936d20d7f0511a2ce33d6a35fbaab815ca02f90e06cea463e6846e61",
         intel: "f69c25c097c62d0f67b630ef9be89bcc4f233e0bff6f1835dfc1104b5e5e2132"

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
