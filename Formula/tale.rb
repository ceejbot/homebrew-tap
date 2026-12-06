class Tale < Formula
    desc "A tail-compatible tool for pretty-printing ndjson files, especially logs."
    homepage ""
    version "0.4.0"
    license "Parity-7.0.0"
    if OS.linux? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/tale/releases/download/v0.4.0/tale-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "8fd713d6ccb7c777a8da9a11d996862d3d3bc913722b0b43a746e0921f1a7e2b"
    end
    if OS.linux? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/tale/releases/download/v0.4.0/tale-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "0198c708c958ce0733ccefc3a1604220034b9333c8a3ef123800375fa1802de2"
    end
    if OS.mac? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/tale/releases/download/v0.4.0/tale-aarch64-apple-darwin.tar.gz"
        sha256 "c59a8492457e15f32adc190da147b2c6de1380a2403f241845e3ce2e3c785c84"
    end
    if OS.mac? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/tale/releases/download/v0.4.0/tale-x86_64-apple-darwin.tar.gz"
        sha256 "bee6e2aac083b3117be0521972f618cb4459095b65ad685a40872090a21e9224"
    end

    def install
        bin.install "tale"

        doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
        leftover_contents = Dir["*"] - doc_files
        pkgshare.install(*leftover_contents) unless leftover_contents.empty?
    end
end
