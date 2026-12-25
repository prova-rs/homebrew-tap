class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.47"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.47"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e3906df3ee930c4438b01905b70c56c18136b64c3f669867372d5004de6d7538"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "883461bd827b6d6eb489ab529721c4cb47da0bf5ddd752297d5e64cf0f32718d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0fc84e97d2aec685b4971ea3f57e9b1b1b81176c9d2fdac3cb206c3a5399c181"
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
