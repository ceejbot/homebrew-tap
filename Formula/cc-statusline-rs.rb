class CcStatuslineRs < Formula
    desc "An opinionated ANSI statusline for Claude Code"
    homepage ""
    version "0.9.0"
    license "Apache-2.0"
    if OS.linux? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.9.0/cc-statusline-rs-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "e7a25f05885597cc453046de9b58421885e7ce4d565bde088a4b20f35e976a07"
    end
    if OS.linux? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.9.0/cc-statusline-rs-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "bbf1597ac3c6da26f14ea6978d78f36da36faa894895f2f4b63d3bcfc4636d90"
    end
    if OS.mac? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.9.0/cc-statusline-rs-aarch64-apple-darwin.tar.gz"
        sha256 "1bac57ce5e50c5134a2ccc6964db3011b2770ac892b7616a533d02686644b345"
    end
    if OS.mac? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.9.0/cc-statusline-rs-x86_64-apple-darwin.tar.gz"
        sha256 "197199ca33f46e7268b5048f70d7c22ec1cf780e1212ecb6b191e5959b2458bd"
    end

    def install
        bin.install "cc-statusline-rs"

        doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
        leftover_contents = Dir["*"] - doc_files
        pkgshare.install(*leftover_contents) unless leftover_contents.empty?
    end
end
