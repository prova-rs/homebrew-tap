class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.33"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.33"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "ccdcde64b13a013b100064db60908c4760a742a4343a5ea5a298c079f3146367"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "cea3e02c043b7b8813b1ba86afebf850d025f9e4abad87a87976ec45c4fcf1ec"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "88815c1a63383f5f7d33bb70769f7d8c31c8a580f2fbd7d27a8c2a8c0a0883a5"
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
