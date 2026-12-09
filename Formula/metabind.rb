class Metabind < Formula
  desc "Build and ship MCP apps from the command-line"
  homepage "https://metabind.ai"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.23/metabind-darwin-arm64.tar.gz"
      sha256 "9eea913fc9425ea31970be81916720abf1503802e9825f5bf813b2042feb9b54"
    else
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.23/metabind-darwin-x64.tar.gz"
      sha256 "edd065670d59a244be5320d7a7cb22e79e8af21219764c0f69fa29f938974553"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.23/metabind-linux-arm64.tar.gz"
      sha256 "a1c185d6a1226ef3f2ddd279fd98815af195c871f61e3219b232f567f77d9e6c"
    else
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.23/metabind-linux-x64.tar.gz"
      sha256 "dfeabebce7086cd1b27d048df7f23bdf155f6a953d856ae35758669d7aeb36b1"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "metabind-#{os}-#{arch}" => "metabind"
  end

  test do
    assert_match "0.10.23", shell_output("#{bin}/metabind --version")
  end
end
