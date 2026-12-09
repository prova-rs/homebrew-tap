class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.19"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.19"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fefe4c596b0d3131fbdae1ae879eeab3b4f9a962556e2d980c180c68ca8e6952"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a557b8fdc508f77ee1e7b62b6215df09a17d4aa5687267c570e0c491671eef1c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c9953695a5681e3d68161d5d14a8fc951b6c76421faab24fb10c2af6d82b4ca0"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.19/prova-v0.30.19-macos-arm64.tar.gz"
      sha256 "203a8ebd6fc067021e3157d4851b693779c62393c45e4e246469fbad9b11a2a2"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.19/prova-v0.30.19-macos-arm64.tar.gz"
      sha256 "203a8ebd6fc067021e3157d4851b693779c62393c45e4e246469fbad9b11a2a2"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.19/prova-v0.30.19-linux-x86_64.tar.gz"
      sha256 "ed8f50ecf7551b94fb9f31cde914914afe4c64357db416bb9862a2b1be7f69e6"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.19/prova-v0.30.19-linux-arm64.tar.gz"
      sha256 "366ba77677859c704c687ca1efa95d1485f2ab93f5aac15abd8b177b90da88d0"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
