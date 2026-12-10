class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.24"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.24"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "1f5d7609d5bffa70dc1ffc4e681fc96ce5701d74244edd121f403b1383edfadc"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "30b166923e1d70469ce69046f06df66d29af3e49855981582e191263871552bd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8f06217255671ebf32bc6281238f4c3c86b339b6d5b866759f07629e4d99f580"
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
