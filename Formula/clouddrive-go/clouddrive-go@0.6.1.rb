class ClouddriveGoAT0_6_1 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.1/clouddrive-go_v0.6.1_darwin_arm64.tar.gz"
      sha256 "4e44bfb86bea0a07e8bd49043a18a48ecc9a33e799cced7485222bc922e8214b"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.1/clouddrive-go_v0.6.1_darwin_amd64.tar.gz"
      sha256 "d3602b1e6b9a63c72106d396ac243ba85ba38deb93c58d8a548b48aee2b567cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.1/clouddrive-go_v0.6.1_linux_arm64.tar.gz"
      sha256 "1a08428df0b66b70c3a6b1fa64682b46bbd8225059c49a1ba530d390278b9fc2"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.1/clouddrive-go_v0.6.1_linux_amd64.tar.gz"
      sha256 "acfd8e3305218b9d414b64f41e8b47fa1c125cf8ed258bde8b7a0743407edc78"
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
