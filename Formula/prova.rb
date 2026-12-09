class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.23"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.23"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4f4a7b5c2e1a8260a75cd15c5dfa54e067964064a149de16e62980791924966c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c2bccc466105f2fffbbf7a8f8594747f342c77cc84f94aa647f2e42af848e6e8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "df9b2f3da7a90aa79741d176ad7a60c9b8be175e69f5d9de26e035ade6a57b1b"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.23/prova-v0.30.23-macos-arm64.tar.gz"
      sha256 "3edfe3c1f8661fbeece6154971e7e53dcca0951efb12680eb63b973a74ce7670"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.23/prova-v0.30.23-macos-arm64.tar.gz"
      sha256 "3edfe3c1f8661fbeece6154971e7e53dcca0951efb12680eb63b973a74ce7670"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.23/prova-v0.30.23-linux-x86_64.tar.gz"
      sha256 "8d6d8450049ec43b93b1884b1cf90770fcd8c2e5c297f18008e622239245189a"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.23/prova-v0.30.23-linux-arm64.tar.gz"
      sha256 "414eb7519e0bb7a59a2a73504e27f9fdb67c1428731238e9ea6940cdbd7ba1bb"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
