class CdgoAT0_8_2 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.2/cdgo_v0.8.2_darwin_arm64.tar.gz"
      sha256 "5c35d8edb213e29098ca51389c6626bfa5514581d932cb26fe7967d03d14427e"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.2/cdgo_v0.8.2_darwin_amd64.tar.gz"
      sha256 "54dc7b577488e6714620b7d206fcf6751c174b91570b73ce10c8b93b357a4799"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.2/cdgo_v0.8.2_linux_arm64.tar.gz"
      sha256 "7ec56963eb2df7b16a1651a48becc4121a474b49a7dfae39abb6a922148843e6"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.2/cdgo_v0.8.2_linux_amd64.tar.gz"
      sha256 "c63a78401c2b73f1c0ee6b3615f094063d97ca11b624484ad69d8072dc845e30"
    end
  end

  def install
    bin.install "cdgo"
  end

  def caveats
    <<~EOS
      cdgo 已安装完成。

      可执行文件:
        #{opt_bin}/cdgo

      查看帮助:
        cdgo --help
        cdgo [command] --help

      默认配置位置:
        ~/.cdgo/config.toml
    EOS
  end

  test do
    output = shell_output("#{bin}/cdgo version")
    assert_match "cdgo", output
  end
end
