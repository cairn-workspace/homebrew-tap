cask "cairn" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.10820"
  sha256 arm:   "33241ae1b66942d276e2119624fc09483b33b433526c1752168d07fb8618e341",
         intel: "115b8fa6e8d906ded9f6c2c8706a7784d7af548553de71862f526e657972527c"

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
