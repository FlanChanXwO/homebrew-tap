class JavdbCli < Formula
  desc "Unofficial JavDB app API command-line client"
  homepage "https://github.com/FlanChanXwO/javdb-cli"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.0/javdb-cli_0.9.0_darwin_arm64.tar.gz"
      sha256 "ce86c85311e987f4c2270111cdba224b9f6ca1ebf210d407a7abb52478e1e675"
    else
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.0/javdb-cli_0.9.0_darwin_amd64.tar.gz"
      sha256 "8b00327134c10ddb6a995572f798039fa5631618cd68fcf2d82bc6ae512da681"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.0/javdb-cli_0.9.0_linux_arm64.tar.gz"
      sha256 "ffd86e9f89266369201288c42a7231e1bf55fe421f0598f41422bbd8fea9aba8"
    else
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.0/javdb-cli_0.9.0_linux_amd64.tar.gz"
      sha256 "c76d3c92d59acc859248994eabf5d5bcae45dc4665738569db73e86524539668"
    end
  end

  def install
    bin.install "javdb"
  end

  test do
    assert_match "javdb version #{version}", shell_output("#{bin}/javdb --version")
  end
end
