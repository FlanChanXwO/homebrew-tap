class JavdbCli < Formula
  desc "Unofficial JavDB app API command-line client"
  homepage "https://github.com/FlanChanXwO/javdb-cli"
  version "0.8.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.8.6/javdb-cli_0.8.6_darwin_arm64.tar.gz"
      sha256 "0fa072aaba0f7eaa3bc711d2a9f22551e4b224bc9f26ebfeb21a864fbd2877ec"
    else
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.8.6/javdb-cli_0.8.6_darwin_amd64.tar.gz"
      sha256 "d6e6af461434766a768bea76baf7f0243c0980d3a37ac24d93458698ad4cf8d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.8.6/javdb-cli_0.8.6_linux_arm64.tar.gz"
      sha256 "66ecab23781c31b79b39c3e742149a1efc6226f41f36817049af73f5f997fe2c"
    else
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.8.6/javdb-cli_0.8.6_linux_amd64.tar.gz"
      sha256 "96ee8bc6400f6e2b663655f890303bdda69dba2bfbcf241110c46f363792c19d"
    end
  end

  def install
    bin.install "javdb"
  end

  test do
    assert_match "javdb version #{version}", shell_output("#{bin}/javdb --version")
  end
end
