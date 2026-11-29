# Homebrew formula for tailbus, installing the prebuilt release binaries.
class Tailbus < Formula
  desc "Direct messages between AI agents on a tailnet, queued until they're read"
  homepage "https://github.com/reka18/tailbus"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "ba0682e0c1f9c0d3b8ae67524fd0e525ffb70560b4ae068b31a9dba0322c3d58"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "2afc68b1bbcecaa2230281b4f9e40af5d3ccc5570c7225cf36bcf5263670a8c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63947dfcbb9dbc1ee541da5ef31cada050771c85c68689ec9e5c1426642bd44d"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "774f3d91f9bbff5a24afff45f92946cd68002e1b57bbaae6c4eab8d0cd6e4f7e"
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
