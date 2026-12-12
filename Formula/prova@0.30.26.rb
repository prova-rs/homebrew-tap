class ProvaAT03026 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.26"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.26"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "56c8fc56f9e09edc3378d1c6a4fb5ee4c8f4edf2700813d673cb653fe21762fd"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3077294e457eec903d5e9a1e2ffc47e60bed71278d406022eb1f132d52c1d285"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bcf6cdb0d99b8c796d5f79491ebdb231081d88fb6b903d3ff8a26c4c528ced68"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.26/prova-v0.30.26-macos-arm64.tar.gz"
      sha256 "4d150b02b56254ae5cbf6f2c04dbd41325a76a9713e377ccbf59f8b1037ba4a1"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.26/prova-v0.30.26-macos-arm64.tar.gz"
      sha256 "4d150b02b56254ae5cbf6f2c04dbd41325a76a9713e377ccbf59f8b1037ba4a1"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.26/prova-v0.30.26-linux-x86_64.tar.gz"
      sha256 "f6d942638f42877bde525cbdc7fe986c4d283ebb317e250ad71abd6073a27c18"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.26/prova-v0.30.26-linux-arm64.tar.gz"
      sha256 "7fa63c49a0cd7d94c418652d541521bd24cc881047a7a9a386e4a5b047cf5270"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
