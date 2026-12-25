class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.12.0/sky-sbx-darwin-arm64"
      sha256 "c5f821ac6b1b2812306660dded9a7a3fa1663efcd6e2d4e307e79e29e2d3c02a"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.12.0/sky-sbx-darwin-amd64"
      sha256 "c58acd882f549c8449043ad99f7f9fb5437c7d03a1853704f1884dd8d514ee28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.12.0/sky-sbx-linux-arm64"
      sha256 "d3241d3b9306423db684da9289cbf19757a4ca77424a9c270dabe1af621a67eb"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.12.0/sky-sbx-linux-amd64"
      sha256 "245a8e7fa53807cdf8c15178858cafaf32f202a313283c4c480934ac3a30680e"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
