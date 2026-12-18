class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.35"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.35"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5fa78bc0f5ed8b27e52f6e8414c86d65301040d6203d7cfe6627c49d383a713b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0e4ecad18836e0470dd6bb8108d351a1e02afad821199b7b448c64730d77c65e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4361d9d5586223f6803d90c32aa58d1b8ce718eb1a5d2638546b95236428e536"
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
