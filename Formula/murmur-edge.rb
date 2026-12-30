class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "372.86+f5ef0f6a"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "cebbbaeaae18749a66f2014c7a3de4f167c3a5bf2aa8c0e8c1b073b5405a8181"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "705e5e6071fa0f6b1fec77a2de035b032762141e5d34359b06bb60ecc76b2d50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "71f85b725ec901b1176f841c2737a20558ec4db6f876b4a7b1eaa7e4a965b948"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "e1a69cf3d50c8ab33e9e5d019cd2389099732fc04adf3b402d12978ea3e27831"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
