# Homebrew formula for tailbus, installing the prebuilt release binaries.
class Tailbus < Formula
  desc "Direct messages between AI agents on a tailnet, queued until they're read"
  homepage "https://github.com/reka18/tailbus"
  version "0.2.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "148e55d9551c02ac5545d035eca2a441ede04cff7474dedb85799c4aeeab7dfb"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "3c437ca9d1e555b9973bbd7c58b352eed6ce273c7b5caf119890fb4a80b3cd65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f6fe632386e2d639b3980f65ecf100fe52db1b3edb901eccd54cb91d3c8fd72"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "90731055bd37dfbda761465c886fb48bf70a6c29b6312ed35994dcc0057dabb5"
    end
  end

  def install
    bin.install "tailbus"
  end

  def caveats
    <<~EOS
      Put this machine on the bus (the background service and the
      Claude Code plugin):
        tailbus setup all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tailbus --version")
  end
end
