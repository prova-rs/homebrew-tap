class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.32"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.32"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4bea8df8f623ad919d2d536ad8ce9dbcaf1de746340756d7e440b3a91b2100b4"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "37654d2c401fa5231cd3635ecfc82e5f053a2fdc1817980d897853d907d0dfff"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c830a5e56d191c5aac5627ba0dac2f78bd4022fdd06e921ee84834ed443b7115"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.32/prova-v0.30.32-macos-arm64.tar.gz"
      sha256 "aed822a1033cbfe81653fe03e4308eae6884eff86b4df4859966447d113336de"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.32/prova-v0.30.32-macos-arm64.tar.gz"
      sha256 "aed822a1033cbfe81653fe03e4308eae6884eff86b4df4859966447d113336de"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.32/prova-v0.30.32-linux-x86_64.tar.gz"
      sha256 "3fce0ae9e019ca79fdddb34a58607d12723b40f9fe27653e2c4ff3027e57dab6"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.32/prova-v0.30.32-linux-arm64.tar.gz"
      sha256 "227e1eab7af67d7b73982a2c5bc978bf2c85e2ca9c5b47e3f5e06de52f60e463"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
