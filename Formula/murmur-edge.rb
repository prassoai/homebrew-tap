class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "337.0+bbfec126"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "39edb677dc2f2e463e59b59ca0f84b446288805e2d4f2422a5b27f32d5a7a72e"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "9b3a3b46c1b32165a2a2229d6d94ba4ecec50644bf23ed336f4bac9d6e38f83e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "af490e82b4dfd1e6ffe46d19ef4ccd3a8d4aad69b2819e2e8ec2d25f5e53f97c"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "60725f2bbe186c1c9928e5013ea7d12577521caaca3418c46ac6a0ed1a3bcf14"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
