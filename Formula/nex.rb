class Nex < Formula
  desc "NexEngine container, Compose, and AI sandbox CLI"
  homepage "https://veyndnex.com"
  version "0.9.0-beta.3"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_darwin_arm64.tar.gz"
      sha256 "69865024bfbdd499332b8fe5a9d3001f8666a668c5f613b24e5113346bec464c"
    else
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_darwin_amd64.tar.gz"
      sha256 "35056cc380c1c4c66e3a267d4ae3b79363cb8c65a26389276ee9a74b4e91e7d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_linux_arm64.tar.gz"
      sha256 "3d51bc0445fd668934b63d101ed307c4e89e5294bbcc5fdddc03fa024d366b48"
    else
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_linux_amd64.tar.gz"
      sha256 "768a169c646595161a966e6733221d910ce163723383949076138451323d9c9a"
    end
  end

  def install
    bin.install "nex"
    bin.install "nexctl" if File.exist?("nexctl")
    bin.install "nexd" if OS.linux? && File.exist?("nexd")
  end

  def caveats
    <<~EOS
      On macOS, install Nex Desktop for the native Apple Virtualization.framework VM runtime:
        brew install --cask ABDULS21985/nex/nex-desktop

      Note: NexEngine Core is currently Core (Beta) — v#{version}.
      Documentation: https://docs.veyndnex.com/
      Discussions & Issues: https://github.com/ABDULS21985/nexengine
    EOS
  end

  test do
    output = shell_output("#{bin}/nex --socket #{testpath}/nexd.sock version")
    assert_match version.to_s, output
  end
end
