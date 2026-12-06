class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.18"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.18"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "58532b9a8ae0a8aab4535a28b16582f3481cf9a03bc94a33c849dde416091a25"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "65a3e5f3a81ee379ee629baccf45f5bce7d3823184ca9f1330639739048d2ec1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "aebb33e49f8fccd616aad26c03732417a93161ffc024864436284658b2e11ffa"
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
