class ClouddriveGoAT0_6_25 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.25"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.25/clouddrive-go_v0.6.25_darwin_arm64.tar.gz"
      sha256 "08ac0a32b62ee13f5a19f47c5ed3ac5438195ed695d55bf34431629220accdad"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.25/clouddrive-go_v0.6.25_darwin_amd64.tar.gz"
      sha256 "e7166d5355c639f219eff3fe7e92330e0dbc5aabadd663365fe09609c23367f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.25/clouddrive-go_v0.6.25_linux_arm64.tar.gz"
      sha256 "80a96416142ca91e75a6f3d7f94e7c977c2c8a69b2bee378ae0375b3ac7effc7"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.25/clouddrive-go_v0.6.25_linux_amd64.tar.gz"
      sha256 "2ef272f17d0ab9fda823a67048ed81085e3fce061be11a644ba1042622512b9b"
    end
  end

  def install
    bin.install "clouddrive-go"
  end

  def caveats
    <<~EOS
      clouddrive-go 已安装完成。

      可执行文件:
        #{opt_bin}/clouddrive-go

      查看帮助:
        clouddrive-go --help
        clouddrive-go [command] --help

      默认配置位置:
        ~/.clouddrive-go/config.toml
    EOS
  end

  test do
    output = shell_output("#{bin}/clouddrive-go version")
    assert_match "clouddrive-go", output
  end
end
