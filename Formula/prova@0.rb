class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.29"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.29"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6d168ccab8246a982cc1b77606ea961e62c1edf942e1e6cdd5b78ca01feb48e1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1dd96f3a17a26f71f1bbcf4c30e58319102d74b8f56f6840c4671f77d3f23fb2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "72a8f7c08cc10433f78069faf183948f33cfd14c907460570b3d607dc48bec05"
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
