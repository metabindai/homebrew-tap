class Metabind < Formula
  desc "Build and ship MCP apps from the command-line"
  homepage "https://metabind.ai"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.22/metabind-darwin-arm64.tar.gz"
      sha256 "188992cd895a936a3a9433fd10ea27a15f33ef0416f8e91619b297fc9dd2e73e"
    else
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.22/metabind-darwin-x64.tar.gz"
      sha256 "11c481da17cd177fcafc1dc34560ea800c7243639fd30adafeb40e1ad160540d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.22/metabind-linux-arm64.tar.gz"
      sha256 "f3e5e3552119d8cf912293fca55d08de5063dfd115e524e6f5c46f782f04cd79"
    else
      url "https://github.com/metabindai/homebrew-tap/releases/download/v0.10.22/metabind-linux-x64.tar.gz"
      sha256 "b2baf509921c014c6318c14b70ea19508527fed0a996cc27e7c94848a4d8ca19"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "metabind-#{os}-#{arch}" => "metabind"
  end

  test do
    assert_match "0.10.22", shell_output("#{bin}/metabind --version")
  end
end
