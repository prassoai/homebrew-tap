class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "344.0+b70bb125"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "7f87d2c26ef461c7b19dfbab7ac25c576ac3c1ce2aee232b79f6d7a44e8e40a1"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "4fc717c0e0ae4aca8e9de2bbba94ebdb3dd7026b1645b3098aa59312e9470968"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "f5633be8d71d1778ef93fb795bdc75f6d1c81c1afa7ef07ba3f77c1f5947fdc6"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "4569182b22a058c9fb78b275ebfd17d2e41ef3fbd8b5e4e993ace3ccec0c6d36"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
