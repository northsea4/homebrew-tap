class CdgoAT0_8_5 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.5/cdgo_v0.8.5_darwin_arm64.tar.gz"
      sha256 "1d925e24781cb3158af4ddcec2bc46b6b713b75e6898f304d3de73709526c7f4"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.5/cdgo_v0.8.5_darwin_amd64.tar.gz"
      sha256 "8505752f1dc6788d238616282355b72c6a1bf5f680793ffb4d4ff58a99fd797e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.5/cdgo_v0.8.5_linux_arm64.tar.gz"
      sha256 "94e7d59b1d336326ecab7ec92b6a66d8f5a46091e9f151191d65701dadafe96e"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.5/cdgo_v0.8.5_linux_amd64.tar.gz"
      sha256 "9676f2f7f28bac461265a119c7bd39bbac112c0eeaee49a6049c08b2c9be2c5a"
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
