class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.29"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.29"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e3ba5962a82a3221e9771b95dd22cdfbbcc4f80e2769e81112f2a718c1caf4c7"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "38ef115d22bdf618c3a5e5d43b6dd0e50cefa4f9e29b09fef01147e1440ac146"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6916de6563099d538dfc4fdfaa0011766e6bafddb4536711d79ec5b477cfc9fd"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.29/prova-v0.30.29-macos-arm64.tar.gz"
      sha256 "3d1ab1703776621ca5dcd7d13f559678d2ef11513286201032786f59e60e8095"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.29/prova-v0.30.29-macos-arm64.tar.gz"
      sha256 "3d1ab1703776621ca5dcd7d13f559678d2ef11513286201032786f59e60e8095"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.29/prova-v0.30.29-linux-x86_64.tar.gz"
      sha256 "6be6d7c0f86c40f7c95db79709a3496c4ae0f4e38bc0cac6510cd75e8bcb6d88"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.29/prova-v0.30.29-linux-arm64.tar.gz"
      sha256 "0acd75d8d09f94bd0eff53851f742402195c31b950dcb298020412d229fdb4fd"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
