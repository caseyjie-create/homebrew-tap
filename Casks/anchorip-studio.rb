cask "anchorip-studio" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.4"
  sha256 arm:   "679ef028f63f11e39ed9e9059a383774d05ee693151a6b31f20005ab3b850168",
         intel: "5da2a0c7b6bfc695164c17ff6d92487a3f8f9d0331089c4a6c51b62f3ed0a984"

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
