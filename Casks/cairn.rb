cask "cairn" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.9803"
  sha256 arm:   "3d3e08ac938e8ad888a618239775876ec77555f6d0c79ea633553560ff2ed163",
         intel: "8df46969daff5f37e73d69bbb5afcbf00f86890beeada41b63e2ff82d4604e19"

  url "https://github.com/cairn-workspace/cairn/releases/download/nsh-stable/Cairn-#{version}-macos-#{arch}.tar.gz"
  name "Cairn"
  desc "Native desktop workspace for orchestrating parallel AI agents"
  homepage "https://cairne.org"

  livecheck do
    url "https://github.com/cairn-workspace/cairn/releases/download/nsh-stable/latest.json"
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
    Cairn builds are currently ad-hoc signed while awaiting Apple notarization.
    Install with quarantine stripped:
      HOMEBREW_CASK_OPTS="--no-quarantine" brew install --cask cairn-workspace/tap/cairn

    If macOS still blocks the first launch, clear the quarantine attribute manually:
      xattr -cr /Applications/Cairn.app
  EOS
end
