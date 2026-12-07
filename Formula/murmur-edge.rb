class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "342.5+59d8fe17"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "50a8cb90e08cb2126515952f6108d31c62bd66bdebfe4322301bb7b44c25834b"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "3b6cdd6900b6ee3262e381ed1203a447f414f4e4f689ad6cd8c9a873fa0b9d87"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "8bc4ebb4ac88dc6dba163245b5ee08f2c07a9a8907c25eabd0f46f6f10b1d7e0"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "6ac4f1c2170a115d5f2ea7850fef30a0acbf97b2d6a812ada2d8dd07f4ce0186"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
