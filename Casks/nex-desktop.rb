cask "nex-desktop" do
  version "0.10.0-native.18"
  sha256 "42caf8308c42258f534eb9050d8ea9f1002a9344017a0016374674ac2cc1ba5c"

  url "https://veyndnex.com/downloads/v0.9.0-beta.4/NexDesktop-#{version}-universal.dmg"
  name "Nex Desktop"
  desc "Native macOS Apple Virtualization.framework desktop runtime for NexEngine"
  homepage "https://docs.veyndnex.com/desktop"

  depends_on macos: :ventura

  app "Nex Desktop.app"

  zap trash: [
    "~/.nex",
    "~/Library/Preferences/com.veyndnex.desktop.plist",
    "~/Library/Caches/com.veyndnex.desktop",
  ]

  caveats <<~EOS
    Nex Desktop is Apple-notarized Universal (Apple Silicon + Intel) using
    Apple Virtualization.framework with an immutable read-only rootfs and
    persistent user data disk.

    Install or upgrade the standalone `nex` CLI without symlink conflicts:
      brew install ABDULS21985/nex/nex

    Documentation: https://docs.veyndnex.com/desktop
    Feedback & Issues: https://github.com/ABDULS21985/nexengine/discussions
  EOS
end
