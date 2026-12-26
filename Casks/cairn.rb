cask "cairn" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.9625"
  sha256 arm:   "88956b1afbaca549606d8a4ab71d8f13dc69be784818b4adcde218a99bc9da95",
         intel: "153083f6a4e5a1863ef69e3c6afa81254f7ae12ce70b5983ce9c1267e66c0f28"

  url "https://github.com/cairn-workspace/cairn/releases/download/nsh-preview/Cairn-#{version}-macos-#{arch}.tar.gz"
  name "Cairn"
  desc "Native desktop workspace for orchestrating parallel AI agents"
  homepage "https://cairne.org"

  livecheck do
    url "https://github.com/cairn-workspace/cairn/releases/download/nsh-preview/latest.json"
    regex(/"version"\s*:\s*"([^"]+)"/i)
  end

  auto_updates true

  app "Cairn.app"

  zap trash: [
    "~/Library/Application Support/dev.cairn.nsh",
    "~/Library/Caches/dev.cairn.nsh",
    "~/Library/Preferences/dev.cairn.nsh.plist",
    "~/Library/Saved Application State/dev.cairn.nsh.savedState",
  ]

  caveats <<~EOS
    Cairn preview builds are currently ad-hoc signed while awaiting Apple notarization.
    Install with quarantine stripped:
      HOMEBREW_CASK_OPTS="--no-quarantine" brew install --cask cairn-workspace/tap/cairn

    If macOS still blocks the first launch, clear the quarantine attribute manually:
      xattr -cr /Applications/Cairn.app
  EOS
end
