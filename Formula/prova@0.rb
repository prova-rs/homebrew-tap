class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.46"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.46"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "2f09861a05786cca11293ae8bc667d16198ce3f7774ce1b4db363219c5d15732"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1f48f386415a489777d819e2339109d49e441c1e415638ff4256aba0c59c1faa"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a1125aa6239029ec92d36dfecfe1e46f8f646323ed9b5533dbf2e06ebbff1a27"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.46/prova-v0.30.46-macos-arm64.tar.gz"
      sha256 "4c5eaafc1bdec3185c6e25c7108449da4de6782b53062ca40d4cb63a752ca3f5"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.46/prova-v0.30.46-macos-arm64.tar.gz"
      sha256 "4c5eaafc1bdec3185c6e25c7108449da4de6782b53062ca40d4cb63a752ca3f5"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.46/prova-v0.30.46-linux-x86_64.tar.gz"
      sha256 "cac63aa9a17fe7723422039c8abc905c0bae5e4b3ba04ef9fb249714f10e37c0"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.46/prova-v0.30.46-linux-arm64.tar.gz"
      sha256 "49a708e283b26fef24d5b30c7b6ce4d3405aacab1d161ff9847364a0e7aa07af"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
