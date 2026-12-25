class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.11.0/sky-sbx-darwin-arm64"
      sha256 "619fc8fd37f67039472541bd5078103dca0b4aae135bf0abf12fb4a036bf372c"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.11.0/sky-sbx-darwin-amd64"
      sha256 "bb762427e5c67b68c54fba40a455b9f4917ac6f7cdbf49700fbb7d4752e26818"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.11.0/sky-sbx-linux-arm64"
      sha256 "fa5c7e35f330d0cb593ab61a68aee575e5c020b3056225e79878aa12026dd506"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.11.0/sky-sbx-linux-amd64"
      sha256 "fab3560e8e16311c9b8c37741f1816391fed44e80efd453aa89e01ab99ac1ab4"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
