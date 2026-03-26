class ClouddriveGoAT05 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.5.18"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.18/clouddrive-go_v0.5.18_darwin_arm64.tar.gz"
      sha256 "f52fb27dfc3baa14e8528b864abf5aee102a60f72954014c05a46bb51f3831f5"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.18/clouddrive-go_v0.5.18_darwin_amd64.tar.gz"
      sha256 "5349a829c8705cd2f8d6e0f83c7f8b34fd3f374c98d9d5acc7f3fc9aaeef87f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.18/clouddrive-go_v0.5.18_linux_arm64.tar.gz"
      sha256 "3d7c06266d6b2ad6f2c5f7f96b2bd9d406e257a1258a0b81878e385714f5cf28"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.18/clouddrive-go_v0.5.18_linux_amd64.tar.gz"
      sha256 "23e4c4530465d2501072b17264e9bb93e62fb68e5454f4fa5bc01b3f300648b1"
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
