class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.34"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.34"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f41a32bae649989e21a6a671b48f00e5ee8b1b45a26f64246efc374e75fbb9f5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bbcd2d5a3e995b2b493ba96c678fb0295a1f2264da83aa38b595868adf6fad5f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "03fc7e88481713df6aa67550f818c9fdb26c7117e22857eb2ff2401698dd5597"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.34/prova-v0.30.34-macos-arm64.tar.gz"
      sha256 "5e29d2681384670f457bc37d46d635eae96f092eaccbfd5ebcdd2cde91a54f49"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.34/prova-v0.30.34-macos-arm64.tar.gz"
      sha256 "5e29d2681384670f457bc37d46d635eae96f092eaccbfd5ebcdd2cde91a54f49"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.34/prova-v0.30.34-linux-x86_64.tar.gz"
      sha256 "95f0a04a69bf753484d22fcfe9dd8b9453a69c7f1bef0ea3d722442a2e3380e4"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.34/prova-v0.30.34-linux-arm64.tar.gz"
      sha256 "00fa0411f63e4f117067b9a330b6a0401f37e7fd4237f67daf2fb07da301153b"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
