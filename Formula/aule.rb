# Homebrew formula for aule, installing the prebuilt release binaries.
class Aule < Formula
  desc "Keeps ephemeral self-hosted GitHub Actions runners ready on your machines"
  homepage "https://github.com/reka18/aule"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "24a63c72555ab1ea2711d10e808e055c0004153eb9d7a92f7439195c54adfa69"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c88eec8fb13336ecaa2d068f335ef5581b7890177caa651f9915514a41874a56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f53d22e05aadb22e590054d6600b75d8b9e89620122b3c07ae49cd2c8b795d1"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "76d6fd2e98b5f1e073efa09ba1d4a1ee0fdf6af568283a3dffc69bafed1192b0"
    end
  end

  def install
    bin.install "aule"
  end

  def caveats
    <<~EOS
      Add a pool of runners and start aulë as a system service:
        sudo #{opt_bin}/aule init
      After an upgrade, on a machine that already runs aulë:
        sudo #{opt_bin}/aule init --repair
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aule --version")
  end
end
