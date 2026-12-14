class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.31"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.31"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "126192e137d8d803c9d75a70aa80c24f80484dc96ce9f8847ae9033b3a91c580"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "668b9a751f504910126050b900cad56294b147dced95e924b12b718cfc3f78a6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4f34f335044a18c5ef796fd8901b824287334ed12aa1ea675e66cdf2308615cc"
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
