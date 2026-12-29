cask "nex-desktop" do
  version "0.10.0-native.14"
  sha256 "860d9650928ba5a3b354b58250b3f235154f36a7a049cc1b12d90369aca9b432"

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
