class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.48"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.48"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "7806f16989e62d95b7963f9e8d9b6fae98fd66423ac42b3b924195f8787bf3a7"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c74df5b88b56d890e97592a6d86b765fa13836386f8ce69a0f17bcfc0fffe153"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "35c1046ade83cab0b572753680d334a73a7f34545e9a95b08f4f1d748ab45612"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.48/prova-v0.30.48-macos-arm64.tar.gz"
      sha256 "5791024bd153427c80a58a19152ead6d7eb247c8f4c408e05eb1adf259ba5fa4"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.48/prova-v0.30.48-macos-arm64.tar.gz"
      sha256 "5791024bd153427c80a58a19152ead6d7eb247c8f4c408e05eb1adf259ba5fa4"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.48/prova-v0.30.48-linux-x86_64.tar.gz"
      sha256 "62f7283fbc68785be4e9dd95ceff449128db83ced36113c44a7b6c9e7b0f8c7a"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.48/prova-v0.30.48-linux-arm64.tar.gz"
      sha256 "106ea59ce7ef136b0887369f39ad1e7833843acf3c0ddb8b6fb1b71cf18a6a59"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
