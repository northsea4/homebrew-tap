class ClouddriveGo < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.5.17"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.17/clouddrive-go_v0.5.17_darwin_arm64.tar.gz"
      sha256 "b33849e2b93175744389ca4f428649519a1b35362bb46033aa96dd615bb1eedb"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.17/clouddrive-go_v0.5.17_darwin_amd64.tar.gz"
      sha256 "91f6d134afa4c3521ae998e791494d78cc577535d813d6f4ad8c1f4ae5743d46"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.17/clouddrive-go_v0.5.17_linux_arm64.tar.gz"
      sha256 "e0d510f55eb2c22ae9604e691099c0330c1bf0600db134aefef92cbc4f5b51ad"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.5.17/clouddrive-go_v0.5.17_linux_amd64.tar.gz"
      sha256 "e01ccc0225ee0f5bd21f29e2a8dd8716e584f391b7891103594a93ae37814beb"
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
