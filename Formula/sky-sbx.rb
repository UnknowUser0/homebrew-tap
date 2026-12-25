class SkySbx < Formula
  desc "SSH and port forwarding to sky-runner sandboxes"
  homepage "https://github.com/UnknowUser0/sky-runner"
  version "0.13.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.1/sky-sbx-darwin-arm64"
      sha256 "e81603ce0c701284b609cc6c60065bd8aacf5e2781b2a33c87641144668ab7b9"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.1/sky-sbx-darwin-amd64"
      sha256 "44bae1945278fdd5262dc9dfbaecc2027a4b2daccd0c2e36f04252ea890f2212"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.1/sky-sbx-linux-arm64"
      sha256 "4e612839bfaed622e83d453f19cb9977b0ecad3a47fbc2f253b000093a651aa2"
    end
    on_intel do
      url "https://github.com/UnknowUser0/sky-runner/releases/download/v0.13.1/sky-sbx-linux-amd64"
      sha256 "ac28e65c961c5bd73e3a365e086c076b20140f8384ff4dc46c6621bed0890536"
    end
  end

  def install
    bin.install Dir["sky-sbx-*"].first => "sky-sbx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sky-sbx version")
  end
end
