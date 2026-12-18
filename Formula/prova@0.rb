class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.35"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.35"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0d0bf48480b605c2f5a125ec49e809e54468fafc966be4abe3abe26e43f8c76b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c74f4c73138b0e3b8d99a2bec253a1b4a9dee68cc4009f147dec5ef18e085b27"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f2a0ae9145cb40cc129060afe052ccbbdd16933276631ab07c569e986d55054d"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.35/prova-v0.30.35-macos-arm64.tar.gz"
      sha256 "68b28af5f60f70a8adcaed9e5f06f6be986eff3b539e0594c23b7794a9fa4cd7"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.35/prova-v0.30.35-macos-arm64.tar.gz"
      sha256 "68b28af5f60f70a8adcaed9e5f06f6be986eff3b539e0594c23b7794a9fa4cd7"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.35/prova-v0.30.35-linux-x86_64.tar.gz"
      sha256 "f36c0bceff85906b5ba8a6f8177e24bec7ba2f2634b602eee0b7e950193d5759"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.35/prova-v0.30.35-linux-arm64.tar.gz"
      sha256 "c96c171887f7ddb226ff6eb9fa025523d7fedc388d24d8cf103f19faed5f6008"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
