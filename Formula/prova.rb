class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.17"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.17"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "167431295e72997bba9472e0093ef9d24739621f98e949eac45b362dd7f7cecb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "caecd68a85ed2814983c18301b9ea2ff8dd0daf7eaf46cfb6b154847b9d51158"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7d188669f79feb43adba5c0614fd9ca03d674afff75eb7a0ef4aa4afdf3ea212"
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
