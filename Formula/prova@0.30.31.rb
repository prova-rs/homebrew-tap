class ProvaAT03031 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.31"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.31"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f8860ce3e31e3de15cae7724b6158fae8b790febfa32accb3622209217f6b7d8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4c128a79f056bebf4de2076a6e506e44ea82ab354817142621279f89ed0f0079"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "18da95409e7af86ecdc243e55f7e9ef4cf822535c06b4597e8e0583596327c8c"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.31/prova-v0.30.31-macos-arm64.tar.gz"
      sha256 "673a6c53ec2a17fd2c326445f255e098253eecb9aaf8257e255de76a8acda18a"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.31/prova-v0.30.31-macos-arm64.tar.gz"
      sha256 "673a6c53ec2a17fd2c326445f255e098253eecb9aaf8257e255de76a8acda18a"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.31/prova-v0.30.31-linux-x86_64.tar.gz"
      sha256 "8251e6c7bd58cab9a3aa8c342d177760d4437155f05b5f6241d3fbd384b47899"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.31/prova-v0.30.31-linux-arm64.tar.gz"
      sha256 "cb0d9d9a3dfc0bb4d141513a302e4dae1a0017cc99f5d9d7000e6389ad2bdb15"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
