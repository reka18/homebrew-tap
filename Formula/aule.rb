class Aule < Formula
  desc "Autoscaler for ephemeral self-hosted GitHub Actions runners"
  homepage "https://github.com/reka18/aule"
  version "@VERSION@"
  license "MIT"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "@SHA256_AARCH64_UNKNOWN_LINUX_MUSL@"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "@SHA256_X86_64_UNKNOWN_LINUX_MUSL@"
    end
  end

  def install
    bin.install "aule"
  end

  def caveats
    <<~EOS
      Create the config (/etc/aule/aule.toml) and the root-only file for the
      GitHub token:
        sudo #{opt_bin}/aule init
      Homebrew doesn't install the systemd unit. It's in the repository at
      packaging/systemd/aule.service: point its ExecStart at
      #{opt_bin}/aule, which survives upgrades.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aule --version")
  end
end
