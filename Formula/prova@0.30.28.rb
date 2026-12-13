class ProvaAT03028 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.28"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.28"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6363760209203066f3c8a785e3a0b07766e74f45e7fc8bacbbf7efc8c562e86e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8e9d61068b84164afb705d5a33b2aad9688e194362b88583e11b05bac4f17c06"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0f48d1b6286c1cefd09cf88b4edd6b76924f84e13b778aad749b4d9b1e50ae80"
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
