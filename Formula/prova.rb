class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.20"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.20"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c74eb82b5fb8e337c2bec840f3ee9a8666d9809d62c086dc33f6041eafe32cb5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6058a004d0a5ad95fb5eebfccdb4ad0caf56a6228462e1d60301fba2c475da64"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a904777ae33ad73f718f2d2a5d99f46835211e8a0e9d97d99386ec59996fe9b0"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.20/prova-v0.30.20-macos-arm64.tar.gz"
      sha256 "092c9088bd2b115b967afa12aa490e4d5ef2d599d5c22dbb5ceb7a1a1d382a66"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.20/prova-v0.30.20-macos-arm64.tar.gz"
      sha256 "092c9088bd2b115b967afa12aa490e4d5ef2d599d5c22dbb5ceb7a1a1d382a66"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.20/prova-v0.30.20-linux-x86_64.tar.gz"
      sha256 "ae12e778cda6204d9acaf00cc11d0c18a63b0cbcd3b8cb97a6d68af37bb1e642"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.20/prova-v0.30.20-linux-arm64.tar.gz"
      sha256 "34054d1690a13324ada66fb1b55ef4cb59093ab2d235e9e06bc08b150aefcba8"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
