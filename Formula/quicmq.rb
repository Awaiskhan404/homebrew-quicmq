class Quicmq < Formula
  desc "Message broker built on QUIC with per-topic stream isolation"
  homepage "https://github.com/Awaiskhan404/quicmq"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Awaiskhan404/quicmq/releases/download/v#{version}/quicmq-macos-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_arm do
      url "https://github.com/Awaiskhan404/quicmq/releases/download/v#{version}/quicmq-macos-aarch64.tar.gz"
      sha256 "PLACEHOLDER"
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
