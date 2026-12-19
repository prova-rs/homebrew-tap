class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.36"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.36"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "82638871c7593e6a163deeb80434e4ec45e79519a4a9d6d01dbb462652af5c6c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0eaf2946ad77a95600453569904651c5c6c87c3cf7b49334944c31bea4715481"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6fb5dd027efea41f86743131b158968ddb5703a64787c5bea1c55257132a55dd"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.36/prova-v0.30.36-macos-arm64.tar.gz"
      sha256 "fafd59e7375e3736e9be774944b19eaee7e3bbbde68124d840e4b175d75cfbb2"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.36/prova-v0.30.36-macos-arm64.tar.gz"
      sha256 "fafd59e7375e3736e9be774944b19eaee7e3bbbde68124d840e4b175d75cfbb2"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.36/prova-v0.30.36-linux-x86_64.tar.gz"
      sha256 "2cba38885cce6ae19eabe3b8b1bcd7ea91dda8c5d3bdef079fee760bee52c9c2"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.36/prova-v0.30.36-linux-arm64.tar.gz"
      sha256 "1f1bd380d5648294dcc93a29c844d133ed7b21f7b9b9f8e7b1073a1e1943063d"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
