class ProvaAT0 < Formula
  desc "Prova"
  homepage "https://github.com/prova-rs/prova"
  version "0.30.21"

  bottle do
    root_url "https://github.com/prova-rs/homebrew-tap/releases/download/prova-0.30.21"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "17a2b72d49044ce9809e27b8ec19ec77719064ff48bd0aee6c4c08bbb4af073d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "87c8b6f353708f2425bcc26a4a5f33f729d1b4d4c5f92c352316d815f87f887d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "477544aa0238cfba9b257db42b37e57f1b3ba484424042febb2db5d99e3d6251"
  end

  # Platform choice uses on_arm/on_intel, never `if Hardware::CPU.arm?`: Homebrew loads every
  # formula once per OS/arch it supports (brew readall), and only the on_* blocks follow that
  # simulation. Hardware::CPU reports the machine actually running, so the old `if` blocks left
  # every simulated target without a URL and readall rejected the whole tap.
  on_macos do
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.21/prova-v0.30.21-macos-arm64.tar.gz"
      sha256 "b613ed25b15d614f5ad37ee3e8df53fba57e1d9ce5a8c70fb1872750a0b8ab80"
    end
    on_intel do
      # No Intel macOS build ships. The arm64 archive keeps the formula loadable on every
      # target; the arch requirement refuses the install instead of handing over that binary.
      url "https://github.com/prova-rs/prova/releases/download/v0.30.21/prova-v0.30.21-macos-arm64.tar.gz"
      sha256 "b613ed25b15d614f5ad37ee3e8df53fba57e1d9ce5a8c70fb1872750a0b8ab80"
      depends_on arch: :arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.21/prova-v0.30.21-linux-x86_64.tar.gz"
      sha256 "19745506ee358a3f3c70cd7ed08d9ab9f9f4f87d44b37964b44e6591bb4b663b"
    end
    on_arm do
      url "https://github.com/prova-rs/prova/releases/download/v0.30.21/prova-v0.30.21-linux-arm64.tar.gz"
      sha256 "9799fba8058c74d97e1306ea664fdea3e361b02b8db167ec3796452bc4b61753"
    end
  end

  def install
    bin.install "prova"
  end

  test do
    system bin/"prova", "--version"
  end
end
