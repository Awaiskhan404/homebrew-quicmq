class Quicmq < Formula
  desc "Message broker built on QUIC with per-topic stream isolation"
  homepage "https://github.com/Awaiskhan404/quicmq"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Awaiskhan404/quicmq/releases/download/v#{version}/quicmq-macos-x86_64.tar.gz"
      sha256 "bb31f9959e9e1b68c1022fc69b0e9c61eab438ba0b63e7204c3c272c1e3ea97e"
    end
    on_arm do
      url "https://github.com/Awaiskhan404/quicmq/releases/download/v#{version}/quicmq-macos-aarch64.tar.gz"
      sha256 "e076106f565b7e4a4a3669928ee9a91eb0967bafb3ae842befca39425f0917bf"
    end
  end

  def install
    bin.install "quicmq-broker"
    bin.install "quicmq"
  end

  test do
    system "#{bin}/quicmq-broker", "--help"
    system "#{bin}/quicmq", "--help"
  end
end
