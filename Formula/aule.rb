# Homebrew formula for aule, installing the prebuilt release binaries.
class Aule < Formula
  desc "Keeps ephemeral self-hosted GitHub Actions runners ready on your machines"
  homepage "https://github.com/reka18/aule"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7569d0a3e1a3f590562db93d0a2a06791cb022ffa5a4cb182aaa5088cf6b4c0b"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "814794f5ad5f2bfd348a58b5cf378f7893706c894ea3ec19833bc91b501e2ad0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "039aeebc2f1f0f0ff471b11a7e1ca06a5e24ff82aa230c6fcf281e7d5957c869"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "829a9aaf368f6779eb36c8a633c49815ae562487584050049aaefb1b758b52e5"
    end
  end

  def install
    bin.install "aule"
  end

  def caveats
    <<~EOS
      Add a pool of runners and start aulë as a system service:
        sudo #{opt_bin}/aule init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aule --version")
  end
end
