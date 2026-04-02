class ClouddriveGoAT0_6_5 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.5/clouddrive-go_v0.6.5_darwin_arm64.tar.gz"
      sha256 "818357a8abd192cfee77cb2cc74c3e0770c5726a6b156923e328476d3cf185fd"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.5/clouddrive-go_v0.6.5_darwin_amd64.tar.gz"
      sha256 "8d6a6cadc178186218796091df4b7fd3976080bc13be22afb3e4c3d640a9aabe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.5/clouddrive-go_v0.6.5_linux_arm64.tar.gz"
      sha256 "6794cb92cdb151d0fcb5acee6ebd35ef2b9277e15848237d4dc3f7df80a5fdca"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.5/clouddrive-go_v0.6.5_linux_amd64.tar.gz"
      sha256 "f2e50a6e8f3ed92a2ea95ad1b222ba206d0438edd0a6a92888555dddddad517c"
    end
  end

  def install
    bin.install "clouddrive-go"
  end

  test do
    output = shell_output("#{bin}/clouddrive-go version")
    assert_match "clouddrive-go", output
  end
end
