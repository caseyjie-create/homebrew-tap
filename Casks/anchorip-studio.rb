cask "anchorip-studio" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.5"
  sha256 arm:   "d2d6b3e4c0b385bef2e110780177b2a517b9be8c9c6c0ce882d897b0548c8beb",
         intel: "e61b4551c78b4c831a1e820f85eb582a56e2a81a54a5bc4bc662ba2f50753a51"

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
