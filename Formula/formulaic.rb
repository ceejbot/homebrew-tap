class Formulaic < Formula
    desc "Update a Homebrew tap formula for a project from a manifest or Cargo.toml."
    homepage ""
    version "0.9.0"
    license "Parity-7.0.0"
    if OS.linux? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/formulaic/releases/download/v0.9.0/formulaic-aarch64-unknown-linux-gnu.tar.gz"
        sha256 "146886d0ea91276896ec1e8ec9a623e6de60e61ed2a06d6e18a0854b173291c9"
    end
    if OS.linux? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/formulaic/releases/download/v0.9.0/formulaic-x86_64-unknown-linux-gnu.tar.gz"
        sha256 "e9dd029d50cbe6d8efa0f72d2c1db75c07492212647a8dd31fade3d43e7427da"
    end
    if OS.mac? && Hardware::CPU.arm?
        url    "https://github.com/ceejbot/formulaic/releases/download/v0.9.0/formulaic-aarch64-apple-darwin.tar.gz"
        sha256 "1aab403098cdee89aeab7b97ecb32902644cca33dfb278ccd5fccfa7fbbf626e"
    end
    if OS.mac? && Hardware::CPU.intel?
        url    "https://github.com/ceejbot/formulaic/releases/download/v0.9.0/formulaic-x86_64-apple-darwin.tar.gz"
        sha256 "56e80e58d7cf8a55c64d7c0e4989389a4b9e8103b4acd41cee65e5edc94fb3e1"
    end

    def install
        bin.install "formulaic"

        doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
        leftover_contents = Dir["*"] - doc_files
        pkgshare.install(*leftover_contents) unless leftover_contents.empty?
    end
end
