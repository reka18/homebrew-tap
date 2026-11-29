# Homebrew formula for tailhop, installing the prebuilt release binaries.
class Tailhop < Formula
  desc "Pick a machine on your tailnets and ssh into it, with preflight checks"
  homepage "https://github.com/reka18/tailhop"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/reka18/tailhop/releases/download/v#{version}/tailhop-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2c7c7e937ce543284209a4b2b64695de4383205796a183300ae40f0d1666fe56"
    end
    on_intel do
      url "https://github.com/reka18/tailhop/releases/download/v#{version}/tailhop-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e91f0fc7d73d2133ef56701dfce5664515cf07a42d990662a36da349cfe4c078"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/tailhop/releases/download/v#{version}/tailhop-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "45720762e77e4aa15ad51b245f923c98849e7e8262bf244e3504ed5d8584eff7"
    end
    on_intel do
      url "https://github.com/reka18/tailhop/releases/download/v#{version}/tailhop-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ad4415276c74e7466e059b7cfd4911470eb9e783f895e24fa4912474f88a4f5"
    end
  end

  def install
    bin.install "tailhop"
  end

  def caveats
    <<~EOS
      Reaching tailnets other than the one the Tailscale app is signed in
      to needs a standalone tailscaled:
        brew install tailscale
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tailhop --version")
  end
end
