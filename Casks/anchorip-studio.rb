cask "anchorip-studio" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.1"
  sha256 arm:   "fee079a1fe454c32d442578dbaceb3ba55e6f20f1c6e2d4ffc48abdf8ef7b405",
         intel: "d815d420f4996f2317abccc408134b821647cfce8ddfdfd4194a10784b2dc737"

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
