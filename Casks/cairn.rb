cask "cairn" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.9507"
  sha256 arm:   "8524d3f6d8bb4bc7a7ecb42509c074bd466fccc96b647ff8a6e32d59de294acc",
         intel: "579cafd99c5cfc2cf9cb13ddca0d5e2ac107fbfd489a7a3f6ed46348e041f165"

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
