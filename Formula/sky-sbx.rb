class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.0/sky-sbx-darwin-arm64"
      sha256 "7b83ed71ba51f45c46489c89fdd2b2f08b9b2d2c850e1ca8b7cc25816d49974d"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.0/sky-sbx-darwin-amd64"
      sha256 "637f09cb4bf26a0b247b056af2d525abcf3ca0f0cd5e32f7c38b4f9987c81a24"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.0/sky-sbx-linux-arm64"
      sha256 "269abd81b5bfc983be71e7d0e37518269fdcfce4e7a38041765440c7f320519d"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.0/sky-sbx-linux-amd64"
      sha256 "f396efd73c1e90b96be5eed3d8bb85e1bf53f6eaad3f1c17319b8598e26dac0f"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
