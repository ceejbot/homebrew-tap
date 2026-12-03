class CcStatuslineRs < Formula
    desc "An opinionated ANSI statusline for Claude Code"
    homepage ""
    version "0.8.0"
    license "Apache-2.0"
    if OS.mac? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.8.0/cc-statusline-rs-aarch64-apple-darwin.tar.gz"
        sha256 "4a74d94e2f258748f0657e7ed97922c0c14b717a67afc5eafe66fda1fc0ddfe6"
    end
    if OS.linux? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.8.0/cc-statusline-rs-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "e6b2c0fc3d84a29e5ee69494497d7d0eef7cbe3992fca9aca163d21283866f2a"
    end
    if OS.mac? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.8.0/cc-statusline-rs-x86_64-apple-darwin.tar.gz"
        sha256 "fde2d60a9b5d61074d50d520773bcdf6737333024706942765a797abc3b33d67"
    end
    if OS.linux? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/cc-statusline-rs/releases/download/v0.8.0/cc-statusline-rs-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "43e51b3e32396416a01ddb52336a8061741a4bf65d3f2b5f47e21d1de8ed9e88"
    end

    def install
        if OS.mac? && Hardware::CPU.arm?
            bin.install "cc-statusline-rs"
        end
        if OS.linux? && Hardware::CPU.arm?
            bin.install "cc-statusline-rs"
        end
        if OS.mac? && Hardware::CPU.intel?
            bin.install "cc-statusline-rs"
        end
        if OS.linux? && Hardware::CPU.intel?
            bin.install "cc-statusline-rs"
        end

        doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
        leftover_contents = Dir["*"] - doc_files
        pkgshare.install(*leftover_contents) unless leftover_contents.empty?
    end
end
