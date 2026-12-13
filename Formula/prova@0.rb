class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.30"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.30"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e644b823663aab75e5b8492e005521ff856e2d47b37e7730219b80cb378cceb3"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7a261ce69eca58fb3f55f6b02d6bbde97e49c43d656d31aa2d18c443d8e5264c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f23fd622b2e567a0eac7add9a14e521af7de730acbf0ff499561cfc28f827ca6"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.30/prova-v0.30.30-macos-arm64.tar.gz"
      sha256 "1ef59f3946e6d487c6d117d8c627e77cd783035760207c34c7bebc2e60a00bea"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.30/prova-v0.30.30-macos-arm64.tar.gz"
      sha256 "1ef59f3946e6d487c6d117d8c627e77cd783035760207c34c7bebc2e60a00bea"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.30/prova-v0.30.30-linux-x86_64.tar.gz"
      sha256 "4dab3757a4ee149836d383d1d2b7b8c51f6a4069679c6cf2915b2555587bd27c"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.30/prova-v0.30.30-linux-arm64.tar.gz"
      sha256 "e9cc877a481af4ea20a8d1bb6a066f115883eb4144884c2c2fd84beda8c6a18d"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
