class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.10.0/sky-sbx-darwin-arm64"
      sha256 "f9dd2ffa3fd796b3edcae85f817b64efecaf0fb22c1da41f0f3eb44129b0e5af"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.10.0/sky-sbx-darwin-amd64"
      sha256 "ea47206a40d657fafa89b35f95553275201d4303beb427b1830360ed307c8046"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.10.0/sky-sbx-linux-arm64"
      sha256 "8b597e7d2125e3154c0e96f0d07935b7bfcb64440e4d8e181d2bfd1a77da105e"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.10.0/sky-sbx-linux-amd64"
      sha256 "2ec25e291673c711ba8b60c34b51c50e5ae6c04a11f04b373db0b7b5084c06b8"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
