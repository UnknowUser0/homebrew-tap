class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.8.0/sky-sbx-darwin-arm64"
      sha256 "66dd0119854e250dd2503838ef936219df718708735b67b03a92efc9c1e42055"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.8.0/sky-sbx-darwin-amd64"
      sha256 "a5fcbf0496402777895113a8ce25b899ddd3aaca9ff3d0bab53f4e3633a6cafc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.8.0/sky-sbx-linux-arm64"
      sha256 "1c92cdc8382514f9341aa833faaa0bec847b1e75a1be7c0727d72393fe22a4e7"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.8.0/sky-sbx-linux-amd64"
      sha256 "986ff6bf9d412853569e401353eae594bc9db0ea83c79e6be2ec1d8a579a4a4f"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
