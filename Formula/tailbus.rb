# Homebrew formula for tailbus, installing the prebuilt release binaries.
class Tailbus < Formula
  desc "Direct messages between AI agents on a tailnet, queued until they're read"
  homepage "https://github.com/reka18/tailbus"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "f168d026e20a5976d5418c5e4c22b3604953863d09e03514a9eb48567a2fd3eb"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "cd5f8af1608bd4b55f644e3b523a0d4827cb27024a2e818c512cc64d7e293585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79d1263c52a9e2a13aff7a0a110b4f44aba2991c6904a123e13778de1b444082"
    end
    on_intel do
      url "https://github.com/reka18/tailbus/releases/download/v#{version}/tailbus-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee0a5d57b01034ba23814c0c79e39c4d17c7ae9c433c732b10ac56ce32bae44b"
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
