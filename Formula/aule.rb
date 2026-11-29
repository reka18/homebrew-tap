# Homebrew formula for aule, installing the prebuilt release binaries.
class Aule < Formula
  desc "Keeps ephemeral self-hosted GitHub Actions runners ready on your machines"
  homepage "https://github.com/reka18/aule"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fa762bcc057e44c8fc0cdf4a90da1e3442a825e188eeca73e3fb259f2e0bd2df"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "58779e3af163afc4a703a31ddea9d1a30a606d0c58c2a52b36f04d5f8689a02b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e55722f58a50eb7d04809fcea7df83d4d30355e2bd33f648f82830ed5cede590"
    end
    on_intel do
      url "https://github.com/reka18/aule/releases/download/v#{version}/aule-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "330550f2b14812396ce2c1b533b655285c6df983c47287f27aadd396017d77c7"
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
