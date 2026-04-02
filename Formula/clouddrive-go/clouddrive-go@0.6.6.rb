class ClouddriveGoAT0_6_6 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.6"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.6/clouddrive-go_v0.6.6_darwin_arm64.tar.gz"
      sha256 "8e9969900c2fbb740469f56417ad7e839ecff31664cf442f87ce3624f4f6931f"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.6/clouddrive-go_v0.6.6_darwin_amd64.tar.gz"
      sha256 "633a6a578a6b4d1e8790ed19b9efd245a3f100d8c9a7e565f2f5a168e37aa92e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.6/clouddrive-go_v0.6.6_linux_arm64.tar.gz"
      sha256 "6dbcfdea31490af3e96954870870f0743b889f3c77e3161050bf9923da2bf240"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.6/clouddrive-go_v0.6.6_linux_amd64.tar.gz"
      sha256 "d9424702462dcef1c6543b2016d120b9d17ce9cb351d4d106d0f3ef7278ed40d"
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
