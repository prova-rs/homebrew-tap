class ProvaAT03036 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.36"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.36"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e3962b05ca549a6bb498e2a01f1104b9a3af080d201eae592d28af2cf8eed4d6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f88cd8d6d56f8b32a82a86c901f774f671a1432a32f4c9205173eaedf875f813"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3a17fcdb2fca4027f73c21875e1d87ac506141eae6bc2edd3f8fc9dd7b3e55c8"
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
