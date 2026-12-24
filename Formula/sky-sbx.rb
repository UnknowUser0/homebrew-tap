class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.9.0/sky-sbx-darwin-arm64"
      sha256 "12e67da21768e02599aac966d220a73b0cb4f7f375db30cf4ea906836fc4dafd"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.9.0/sky-sbx-darwin-amd64"
      sha256 "0a723c1fc95fb75a465e7dd6778b3f15ef87d762dbced6d58f64d696abe99517"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.9.0/sky-sbx-linux-arm64"
      sha256 "dcccfa881cffe3adf07d2d78596c53f612f95a5244f90ba6c57a0211f5cea491"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.9.0/sky-sbx-linux-amd64"
      sha256 "38b652f82077221c4144acf72548ebc42aa2865b751f541e6e0fdca473e67732"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
