class ProvaAT03015 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.15"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.15"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8cea0261b5438a6fdd2bc7f537eec3f72fd8c792fb0f7dedd3dc1147ad7f33ac"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "c9477dec381f0ef7561bd337d61af350f8a5fe62e5d8261cd180dc11f89d35ca"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2a1fa43f0992b88ec65198105b6887a95cd3b26c32af61cfebb8e133a444cae8"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.15/prova-v0.30.15-macos-arm64.tar.gz"
      sha256 "ea6b8c2904f67789821d7397aee183b6cea9c5ca36dd2527a68b40335668af82"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.15/prova-v0.30.15-macos-arm64.tar.gz"
      sha256 "ea6b8c2904f67789821d7397aee183b6cea9c5ca36dd2527a68b40335668af82"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.15/prova-v0.30.15-linux-x86_64.tar.gz"
      sha256 "8236c2275fc2814edbaccce2d3e3104e4c37c8076da99f3b5375e473ecebc094"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.15/prova-v0.30.15-linux-arm64.tar.gz"
      sha256 "7b9a43edbd6a897b0b6777713254fd657ef55c2e657e207cab58ce8a5ea107e5"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
