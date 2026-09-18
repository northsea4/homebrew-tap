class CdgoAT0_8_3 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.3/cdgo_v0.8.3_darwin_arm64.tar.gz"
      sha256 "e6e1ab8d3b140b200a20cd1b20659e9b870edd6629be0c02bf549fa8b6182469"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.3/cdgo_v0.8.3_darwin_amd64.tar.gz"
      sha256 "801e87b0aae96187c68bf453a7d1ba3b0b4ba69302827b2a0a46a9f32cdd9920"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.3/cdgo_v0.8.3_linux_arm64.tar.gz"
      sha256 "2a15fff85b6e39e648d4c052d6e27c8dd29af8ffffa51b446e50dd5bac4bb355"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.3/cdgo_v0.8.3_linux_amd64.tar.gz"
      sha256 "3b2cc0ebfa1c5d3ec65e6bb7c372728b0eb770f0d6d4c1e946db81318442b313"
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
