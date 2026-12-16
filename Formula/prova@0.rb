class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.33"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.33"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5c1f986c62ecf8196eb9a9ce0b46c04d0bc98700908b29d2a33f18aef87ce6e0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f5bfca03456a0bad0229409490fb604f37edd7dd7d84af548403d0cbb504aa23"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "02db623441d6614de9ccb68f50429f7bd7acff2d139df878c63a73877998b07c"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.33/prova-v0.30.33-macos-arm64.tar.gz"
      sha256 "b0d0829d23fb171817f3e9e86ca83af6c379f6fdecdea7643ff869e00eb61ce8"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.33/prova-v0.30.33-macos-arm64.tar.gz"
      sha256 "b0d0829d23fb171817f3e9e86ca83af6c379f6fdecdea7643ff869e00eb61ce8"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.33/prova-v0.30.33-linux-x86_64.tar.gz"
      sha256 "871b5ce2f6da498e557f09839c62f0f97a2e39a2cef60f906e2b5a263414622f"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.33/prova-v0.30.33-linux-arm64.tar.gz"
      sha256 "44750224ba1604995a3b800b052f485495788e71b4a744cf4b145d16815f6c88"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
