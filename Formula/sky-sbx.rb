class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.7.0/sky-sbx-darwin-arm64"
      sha256 "ad7737ee66236b4b39089996318df158b03d36509e364d5b7e693ded77c5951b"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.7.0/sky-sbx-darwin-amd64"
      sha256 "99b0d672c35357b3989e2ec306292c2b0228079263f6ff37ec7db60f907adf85"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.7.0/sky-sbx-linux-arm64"
      sha256 "c8e0197d9d6f65b77fd61b72d32532972b00eb2b09db1844ec7872dfe14a6572"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.7.0/sky-sbx-linux-amd64"
      sha256 "cb872b02e4685034390fbb79c59e0f34dd7508fe014d14e5c5bbdd519fd1a6f6"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
