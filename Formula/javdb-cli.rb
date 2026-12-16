class JavdbCli < Formula
  desc "Unofficial JavDB app API command-line client"
  homepage "https://github.com/FlanChanXwO/javdb-cli"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.1/javdb-cli_0.9.1_darwin_arm64.tar.gz"
      sha256 "643decbac481ce05cc801855e6328d23c340f09b2f62b6b90dd909366715d678"
    else
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.1/javdb-cli_0.9.1_darwin_amd64.tar.gz"
      sha256 "d316db647e1d650b64def57eab3876711b678225ce3034c6777882c53538cb16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.1/javdb-cli_0.9.1_linux_arm64.tar.gz"
      sha256 "4a981dfd650f834630d84d168ca8e13c07853c4f2696ad8cfeee6b88494defe0"
    else
      url "https://github.com/FlanChanXwO/javdb-cli/releases/download/v0.9.1/javdb-cli_0.9.1_linux_amd64.tar.gz"
      sha256 "bcc125496ad3aeb0ca6259667c310b9fb69f057c861f2bbbe67725c704825724"
    end
  end

  def install
    bin.install "javdb"
  end

  test do
    assert_match "javdb version #{version}", shell_output("#{bin}/javdb --version")
  end
end
