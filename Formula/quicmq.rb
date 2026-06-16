class Quicmq < Formula
  desc "Message broker built on QUIC with per-topic stream isolation"
  homepage "https://github.com/Awaiskhan404/quicmq"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Awaiskhan404/quicmq/releases/download/v#{version}/quicmq-macos-x86_64.tar.gz"
      sha256 "df2a23abd85c68795de26d35937b3e45be2367f4163431398ee604243566e637"
    end
    on_arm do
      url "https://github.com/Awaiskhan404/quicmq/releases/download/v#{version}/quicmq-macos-aarch64.tar.gz"
      sha256 "d920b7bc5d5f9ffc44eef6d1a6b9132b858cf4e91cea43a050062ee507597acf"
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
