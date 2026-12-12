class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.27"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.27"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "184ede5fb99f2781d75b189ce0eb6b9ced8b9410c476bdae135d8cf80dab723b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "26a52a377e9c038d1161c211c1db41871ebb75f5737e0902576c1029412bdd91"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7f71a20f6d4564635122c8917d96a2d0252a05bdee22fee01dab93e35a0191fb"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.27/prova-v0.30.27-macos-arm64.tar.gz"
      sha256 "466935d21a856833fb68ff481e83753839d1238662deb414071dfa0b973e15cd"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.27/prova-v0.30.27-macos-arm64.tar.gz"
      sha256 "466935d21a856833fb68ff481e83753839d1238662deb414071dfa0b973e15cd"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.27/prova-v0.30.27-linux-x86_64.tar.gz"
      sha256 "1942ed0fcee56b99ac9ddc233c369200576ac32c0ec983e858f10fc7e6e15bf1"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.27/prova-v0.30.27-linux-arm64.tar.gz"
      sha256 "b917c6916ef860c20156f96c8adab22c9051a4a5e1fb90fd8fe8a4e01b8c8c6e"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
