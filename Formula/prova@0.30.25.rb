class ProvaAT03025 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.25"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.25"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "5469cf6b3429726111f61489059c8a8ff0581ed0d32257c3efa77f1c99a92206"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5a3bf79c046a8c2891a0a38088a36f6b9531141c3eb2345804fcc0867462625d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e6dcf820e4ad1c7f65b0eaab891f0aa7d1eee296cfed0a4c442937a2a3bce9b0"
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
