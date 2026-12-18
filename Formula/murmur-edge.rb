class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "356.11+ad670528"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "14399386d4cd2006b58e3f4f7b8f9d2803edecab73edad351ce1eb4da9cbd588"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "29a06ebf5c3f1bc20c0cfd264b6e0b9060c54e38d2b6ff35a3a8847909d24864"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "e89f5dab2a728f5ad850dedb6c9f6f89a489865724c5455a45f2455702f15938"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "b4dc9cc7c457d15c3948b790c0140cb65e2b1cee71a09c5e202691f2c6167b4d"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
