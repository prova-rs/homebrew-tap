class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.25"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.25"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b9afff29f0923ae1d7e31ab2c5b8c453feb92b0162a9237961a547dd26e3b259"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "eec014e0cd1ca42a1be7cd0376d7c5fcaebcfe117cc710f56885a1a92089b536"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "214938290b36627cd11be07242a2840ff52083b6f8e4f7e3733e156e931cb2d7"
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
