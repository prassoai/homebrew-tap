class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "343.4+0a0625e3"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "3280f0209dc6f011d8c1b1c02f5ef6e102e3c9fe9ce6fa88355a7c3bb6896676"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "aed0f1edf2d112f7f7022f0bc3600a20922066fdb2e7e675ae23d42fac1ee453"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "6ef10ebbdcaa9f10730b051ce8f3a0e70aba738c68b5f6a5b95dd153b6bd10ce"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "1929e43fcbacd480ddb2dc2cce865a57a1450e42ca22d18c9b94aba9bdabc7f7"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
