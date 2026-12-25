class Prova < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.47"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.47"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "50ed747ed80715c0be82a9423654dc5939976ecd6ab4eb58e95b8f75088b055c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5885046c710b0b862e5cb7bd2bac8f2213ebc63bc63d0309229f344ec7832912"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a9b0c553ecaa6b7dc3b046422525f8ce11a3f236280a9c74bf08bec8869c0f7e"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.47/prova-v0.30.47-macos-arm64.tar.gz"
      sha256 "e0b0a54032a42adc04b4e9df7d104d148a48b8b5109f772748f690cf2874bc34"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.47/prova-v0.30.47-macos-arm64.tar.gz"
      sha256 "e0b0a54032a42adc04b4e9df7d104d148a48b8b5109f772748f690cf2874bc34"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.47/prova-v0.30.47-linux-x86_64.tar.gz"
      sha256 "42552c6a44ebb90501ad74dca47a3aae5ecdc93eab7cc96f722544e1c1c0479f"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.47/prova-v0.30.47-linux-arm64.tar.gz"
      sha256 "3d0f159503205a00043747dceec9e8fde0005b77a635667eac8d404644b46c5b"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
