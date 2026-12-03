# Homebrew formula for tailbus, installing the prebuilt release binaries.
class Tailbus < Formula
  desc "Direct messages between AI agents on a tailnet, queued until they're read"
  homepage "https://github.com/reka18/tailbus"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "731065cd9b94cfc2f288e0914ee943eeed64623bab5553c18258376959d520ff"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "fe2b3de4e99e2c0ec75eef00fe78dff4f3e2615c3448b6cb37f2d1eb3d52ceb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21c60b53ee8ff8de065e86fa2eb83f826356f2b0f737fe0440139fa05fa4cb3a"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e482c4e7d2dd14572d1c713f6eed7aac0c77e5dec5f22b9f23f1b9d9cf91e2c5"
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
