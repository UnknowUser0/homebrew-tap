class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.0/sky-sbx-darwin-arm64"
      sha256 "c9b668976458a7195365b439e1b084a80b0e1ef45127d0accfef6edfd3dd23bf"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.0/sky-sbx-darwin-amd64"
      sha256 "125f9695cc4f4ba7bb4c0e312b29c9576e950b0d0b830703e6ff31f2e1e026ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.0/sky-sbx-linux-arm64"
      sha256 "88e2d876033a9d79a618b221c409fb25d8514acd9b036747cb9996a9e271a651"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.14.0/sky-sbx-linux-amd64"
      sha256 "8e9ae37477e5b641b66f4fa4cc2777c7b09f7a3728c0a5d1dd64d94f179f7e24"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
