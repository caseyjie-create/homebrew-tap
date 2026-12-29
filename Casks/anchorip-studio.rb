cask "anchorip-studio" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.3"
  sha256 arm:   "4bcf4eb92116fffba16657783b4569037f3529f2da94cf0e0472106d8c97fea7",
         intel: "a2ec64a81ece3490a7f6322057ca565f769c6099a989268ea6aaa071b30a1329"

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
