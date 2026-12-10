class ProvaAT03024 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.24"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.24"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "4a62db6e370c01ba3dba1c9a0c4d1fd73d47fafbc3010c4aa550b097bbd2aa6f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bd408f1c8cdbf911856e9b05e9ed7b3820a94aace767a06d38300bb0e0f45981"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c1f81b57a6a35e081694a4f16646cb357d49159a693dc9ffda232c935ba8af24"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.24/prova-v0.30.24-macos-arm64.tar.gz"
      sha256 "c870f5ed5dfdf981318bad3e6013362caf6d2326a371a611300231f3256723d5"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.24/prova-v0.30.24-macos-arm64.tar.gz"
      sha256 "c870f5ed5dfdf981318bad3e6013362caf6d2326a371a611300231f3256723d5"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.24/prova-v0.30.24-linux-x86_64.tar.gz"
      sha256 "d611f76e93e6d051914cf7d556a28cd5b6ee69e713b3fe395a4d5a0b2c830e23"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.24/prova-v0.30.24-linux-arm64.tar.gz"
      sha256 "2a904332516d032a77579bbcbb1029852bf01689bcf959be9e99af54e329df89"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
