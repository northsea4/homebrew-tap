class ClouddriveGoAT0_6_13 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.13"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.13/clouddrive-go_v0.6.13_darwin_arm64.tar.gz"
      sha256 "7458018d515e4aa4a258a7581a947104f327dd259adf8ce12f7e635f83475c7a"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.13/clouddrive-go_v0.6.13_darwin_amd64.tar.gz"
      sha256 "6326c3290655954a06c295b6023fdd325025eecd5e37f0a6483a7925edf15d0c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.13/clouddrive-go_v0.6.13_linux_arm64.tar.gz"
      sha256 "2dea083890ceab136415196102bcbf494d64a0498ade81e8544908a530d1861f"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.13/clouddrive-go_v0.6.13_linux_amd64.tar.gz"
      sha256 "659d87ec861d456176655bd6222333ce02eda48ca123dbdd13d4eb69047f4ff2"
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
