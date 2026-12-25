class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.1/sky-sbx-darwin-arm64"
      sha256 "132a482cbcf1971b956d773975a94d10051ee349dd86d7314e8282f398bacd07"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.1/sky-sbx-darwin-amd64"
      sha256 "8a3d78d914c0f2ad8f77dbd0e3d4992e4a3cb8801166e8a69d94cfa2ad3d496a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.1/sky-sbx-linux-arm64"
      sha256 "e43cdd0656480e27ffe06461bfb976bf54180d778810810276e2b06b7fc1a83c"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.1/sky-sbx-linux-amd64"
      sha256 "49b3a2f94d39074eed1c89281cda9178a9562de8f4ba1481f0a12ea7e94ada28"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
