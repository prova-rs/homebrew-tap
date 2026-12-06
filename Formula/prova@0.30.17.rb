class ProvaAT03017 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.17"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.17"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d6bacc400884e99364e77818af54dcc43526d2444c102a5b56f55c70e9edde4d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dcd3ff4bbea603f36914614d950194891d0cbbeb826e8e07bbeb9062715ceb92"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f2c30d03eddfc92c36f76983847b41bc2e3e3699816e778d25ab35c5208a406a"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.17/prova-v0.30.17-macos-arm64.tar.gz"
      sha256 "7759834abf0677d418b00c4b229e7f71ac973839807131087e6d22b7e1513a39"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.17/prova-v0.30.17-macos-arm64.tar.gz"
      sha256 "7759834abf0677d418b00c4b229e7f71ac973839807131087e6d22b7e1513a39"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.17/prova-v0.30.17-linux-x86_64.tar.gz"
      sha256 "9f11274ab4a244a37482c427ed375db5081883bf301bf4227d957067c0ab73fb"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.17/prova-v0.30.17-linux-arm64.tar.gz"
      sha256 "6c72798929942518b1ccdae8a1f3e192c8f28f0e366a427b891f3e3fba7c622b"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
