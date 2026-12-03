class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.15"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.15"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "490475560d41d0d26f4e81b31f4e67d5d3340c2b0c7e56665d6c013a7ede9e3a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a024455b98bbcc9f1816bfd42bb470d408609bf50736a9041f86ebab5ddc6752"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e5e826cffd8f1cd88594d487a2d8d0b9350153d9837257d7b895d54adaf0327b"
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
