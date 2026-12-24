cask "cairn" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.9358"
  sha256 arm:   "6f8babbbd011328925fa59914e4998709af6172de05bf3e4db1b4fbb1893b851",
         intel: "a3d56d07eebf4c261d949151fc6c98bd4f8415de21c13faa94360cf927561235"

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
