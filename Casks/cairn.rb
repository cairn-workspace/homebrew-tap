cask "cairn" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.10621"
  sha256 arm:   "7f57262791a2584fbf8ddd0ebeafcd5aa055ca49815216fc21660cd43e216aa6",
         intel: "71424c40a5dd12303b87d1161f7c37ebe4fcfcb7127082529677406b94e0d1ea"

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
