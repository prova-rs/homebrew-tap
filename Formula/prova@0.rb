class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.25"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.25"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "71de1f92679c8eef92f2bfe9702981d64f9849d498acc449891bcf64f1f35464"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "58cfee122afd891a6fd134dd8013655b84846e0ebee1961a1030e1e0ecba2359"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f60dafcb2cf93fc9778533f471acc1a23933966ad9dde9b078239ba701664001"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.25/prova-v0.30.25-macos-arm64.tar.gz"
      sha256 "0946ea9eccde1a980e5d83e9b1d1b072984184c551548388c82fa0bdd49b193e"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.25/prova-v0.30.25-macos-arm64.tar.gz"
      sha256 "0946ea9eccde1a980e5d83e9b1d1b072984184c551548388c82fa0bdd49b193e"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.25/prova-v0.30.25-linux-x86_64.tar.gz"
      sha256 "c2d4a64f7a16c20640c1890f35a911e9016a030a7e63b9bcd1ef2d92c0bd4518"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.25/prova-v0.30.25-linux-arm64.tar.gz"
      sha256 "911976c947ce6b415d4dcedd87f45f7227337fabfdbde8fb69b985ea08923056"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
