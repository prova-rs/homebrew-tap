class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.18"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.18"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "24cdb226334e8f13890f8c48e0d0732c6268d0c0ebcbb467e33cc4a2aea6b2e8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7732ecca5644f5c9076d75a39bc199f7c487f65e3762191a3d078d16be760d76"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7cd2bd31a9b1ce0d2fa0a7d206ff84e8681567cc96c7a6d6ca2ccb9b08e2bca7"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.18/prova-v0.30.18-macos-arm64.tar.gz"
      sha256 "aa4d8332fcbc86f964b80347f76c47936859ad930431b6d4402105d684f9f87a"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.18/prova-v0.30.18-macos-arm64.tar.gz"
      sha256 "aa4d8332fcbc86f964b80347f76c47936859ad930431b6d4402105d684f9f87a"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.18/prova-v0.30.18-linux-x86_64.tar.gz"
      sha256 "317bb535b23d5e888f1092a9bce12dc5dbc047ad1df15db72d123a5cdc2dd1de"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.18/prova-v0.30.18-linux-arm64.tar.gz"
      sha256 "50fb45ef842281b05ff13f7e8f61c543e268bdbc5af694ad6a28b99c71eaf466"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
