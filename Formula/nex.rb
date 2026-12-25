class Nex < Formula
  desc "NexEngine container, Compose, and AI sandbox CLI"
  homepage "https://veyndnex.com"
  version "0.9.0-beta.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_darwin_arm64.tar.gz"
      sha256 "390dd983fe5635afac8679537db4acfb7086536553b76f976d49a010d183a188"
    else
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_darwin_amd64.tar.gz"
      sha256 "2cbffa712c035054e2e8c07cd887cb0c310c9559ca27e7228f98b4eaa5160d1f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_linux_arm64.tar.gz"
      sha256 "670a2b427526362d4241fdf0ff6caeabb64fcce315b1bf7911439eb1edbf8088"
    else
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_linux_amd64.tar.gz"
      sha256 "3207028be126c94c0ee46c619aa28d52c5b6fcdb4929f46c9087fa0ea40638ff"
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
