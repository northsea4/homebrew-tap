class ClouddriveGoAT0_6_2 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.2/clouddrive-go_v0.6.2_darwin_arm64.tar.gz"
      sha256 "e69ff20b3c55d133115150406381a673d77fcc9946b5cb486dc522b96dc28a08"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.2/clouddrive-go_v0.6.2_darwin_amd64.tar.gz"
      sha256 "fa01efea6652ea8d8d0c6f4fba22213dc9237d431673bb653f82d56df5703bd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.2/clouddrive-go_v0.6.2_linux_arm64.tar.gz"
      sha256 "418d9de35b291cff229f52a19d949e09d489bd9d56002c5149126c90b3ad38a9"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.2/clouddrive-go_v0.6.2_linux_amd64.tar.gz"
      sha256 "d85ac89e787864903c474b7adaf5c93ca010dd83999b8228fe82406ff951486f"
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
