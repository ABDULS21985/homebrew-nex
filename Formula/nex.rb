class Nex < Formula
  desc "NexEngine container, Compose, and AI sandbox CLI"
  homepage "https://veyndnex.com"
  version "0.9.0-beta.4"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_darwin_arm64.tar.gz"
      sha256 "fa6aacf2ec3538c7717661b12a12ed0490463c276b0b5b14ae94737cc43d0a26"
    else
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_darwin_amd64.tar.gz"
      sha256 "02e73aaaadf665bddb8c7e37a4eb019213f3786cb062c3b5871975c6c50edec7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_linux_arm64.tar.gz"
      sha256 "ebe7461a7315b7732c6f1a9f913125b87e5bcdb9d04ad56d9527f1664d1e3440"
    else
      url "https://veyndnex.com/downloads/v#{version}/nex-engine_linux_amd64.tar.gz"
      sha256 "541152f06bcf7126a4511ce72e3a5b60bce1be5a21557d03defd8541ac69cacd"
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
