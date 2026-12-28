cask "anchorip-studio" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.2"
  sha256 arm:   "ceb8c2660ad8c2ca49e7cc0d0c83bcc4e0cd1c9f095e2bcdd7eb3636f5a4459c",
         intel: "72d420f4780f7d2c0b069953fa4cc69e4276a9c8214890ca91cf9bd2a732e5a7"

  url "https://github.com/caseyjie-create/anchorip-studio/releases/download/v#{version}/AnchorIP-Studio_#{version}_#{arch}.dmg",
      verified: "github.com/caseyjie-create/anchorip-studio/"
  name "AnchorIP Studio"
  desc "Fixed residential IP gateway, drift kill-switch, and isolated workspace launcher"
  homepage "https://anchor-ip.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "AnchorIP Studio.app"

  postflight do
    # Strip browser/download quarantine flag on ad-hoc signed builds so macOS Sequoia /
    # Apple Silicon opens smoothly without the Gatekeeper "damaged app" dialog.
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/AnchorIP Studio.app"],
                   sudo: false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/AnchorIPStudio",
    "~/Library/Caches/cc.anchorip.studio",
    "~/Library/Preferences/cc.anchorip.studio.plist",
    "~/Library/Saved Application State/cc.anchorip.studio.savedState",
  ]

  caveats <<~EOS
    AnchorIP Studio has been installed to /Applications/AnchorIP Studio.app.
    If macOS still blocks the first launch, run once:
      xattr -cr "/Applications/AnchorIP Studio.app"
  EOS
end
