class ClouddriveGoAT0_6 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.0/clouddrive-go_v0.6.0_darwin_arm64.tar.gz"
      sha256 "b497fb8dd17d9c40add7a95e70d31cfc48f0bcb432469c626cff80ab25fc1d3a"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.0/clouddrive-go_v0.6.0_darwin_amd64.tar.gz"
      sha256 "4564906c1504d6ba3c403e8a159e67cdba8e3aea20b8a50fe36c86d0c5f65b7a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.0/clouddrive-go_v0.6.0_linux_arm64.tar.gz"
      sha256 "680e3653c564ba7dec020354b870dfdc516b222e0b593e1e2941252401b5a6cb"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.0/clouddrive-go_v0.6.0_linux_amd64.tar.gz"
      sha256 "a6d72e7f8c927e7117866f7145c884459411b17c2436eddb68a84d76dcd5f703"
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
