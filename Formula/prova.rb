class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.28"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.28"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "796e3904e1036283491ea87f599f745ba6e2de668716761b19c2f1577c1ac1a1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4224c5a22e07d08d3e204455715972b76a5dafe1b36f8c33aa9a99d1dd6a732b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b4adca203285ce0f6a3aa9bb0ca75e23cbdd1ad2ca9c964ef7d87520595741cb"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.28/prova-v0.30.28-macos-arm64.tar.gz"
      sha256 "08cedfc6c1d43de964ee46b22597eb4a5a692c03dcb9a9215391babeb6e75abb"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.28/prova-v0.30.28-macos-arm64.tar.gz"
      sha256 "08cedfc6c1d43de964ee46b22597eb4a5a692c03dcb9a9215391babeb6e75abb"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.28/prova-v0.30.28-linux-x86_64.tar.gz"
      sha256 "e90eebc29d45d4c5269bee9d0efb6f33e242c89f416312adb39de627e3db09fe"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.28/prova-v0.30.28-linux-arm64.tar.gz"
      sha256 "eb4f2b718bf691e2ffee1d7db34f8c180435f25d7d01d1b0057931cdc017fc1e"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
