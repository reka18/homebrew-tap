# Homebrew formula for Telchar, installing the prebuilt release binaries.
class Telchar < Formula
  desc "Terminal coding agent, fully local and careful with your machine"
  homepage "https://github.com/reka18/telchar-code"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reka18/telchar-code/releases/download/v#{version}/telchar-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e1dc388f86d8f37b897a956ba3e9e5399374bc7a009cbbc4cd0acb055d98c8be"
    end
    on_intel do
      url "https://github.com/reka18/telchar-code/releases/download/v#{version}/telchar-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "296325de38fbd37b230d4f52acd23780f35b6e1285a756ff13d9757e4a42384d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/telchar-code/releases/download/v#{version}/telchar-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ee1280042b011698dc2ec79b0cbde97dfa11ac027ddaf8e1cae1e4fcfbc4398f"
    end
    on_intel do
      url "https://github.com/reka18/telchar-code/releases/download/v#{version}/telchar-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e09b2cf19c33e6bd46d04d8a3410a348f2208e5f0881bdfcc9824aa5ed30d829"
    end
  end

  def install
    bin.install "telchar"
    # Telchar's own tmux for background sessions (D92), beside it.
    (libexec/"telchar").install "libexec/telchar/tmux"
  end

  # The banner every installer shows (packaging/banner.txt, without the
  # Enter prompt: Homebrew shows caveats after it has finished), then how
  # to give GNU screen and tmux full color (packaging/color-tip.txt, D83).
  def caveats
    <<~EOS
      ╔════════════════════════════════════════════════════════════╗
      ║                                                            ║
      ║   ⚒︎  Telchar Code forged successfully                      ║
      ║                                                            ║
      ║  ████████╗███████╗██╗      ██████╗██╗  ██╗ █████╗ ██████╗  ║
      ║  ╚══██╔══╝██╔════╝██║     ██╔════╝██║  ██║██╔══██╗██╔══██╗ ║
      ║     ██║   █████╗  ██║     ██║     ███████║███████║██████╔╝ ║
      ║     ██║   ██╔══╝  ██║     ██║     ██╔══██║██╔══██║██╔══██╗ ║
      ║     ██║   ███████╗███████╗╚██████╗██║  ██║██║  ██║██║  ██║ ║
      ║     ╚═╝   ╚══════╝╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ║
      ║                                                            ║
      ║               ██████╗ ██████╗ ██████╗ ███████╗             ║
      ║              ██╔════╝██╔═══██╗██╔══██╗██╔════╝             ║
      ║              ██║     ██║   ██║██║  ██║█████╗               ║
      ║              ██║     ██║   ██║██║  ██║██╔══╝               ║
      ║              ╚██████╗╚██████╔╝██████╔╝███████╗             ║
      ║               ╚═════╝ ╚═════╝ ╚═════╝ ╚══════╝             ║
      ║                                                            ║
      ║       🔥 Golden fire → mithril code. Ready to forge.       ║
      ║                                                            ║
      ║                                                            ║
      ║                                                            ║
      ╚════════════════════════════════════════════════════════════╝

      Using GNU screen or tmux? For full color, run once:
        screen:  echo 'truecolor on' >> ~/.screenrc
        tmux:    echo "set -as terminal-features ',*:RGB'" >> ~/.tmux.conf
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telchar --version")
  end
end
