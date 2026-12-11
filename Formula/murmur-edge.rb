class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "346.0+a3fd1395"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "7c823c330ce21a5c39d90c80cbc0048b85e72d7353be63ab7c20fe46e8cdaffe"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "7e7fb58da31de041f82541a1df54ae8c78cb0f2c49cf2d5b1aa06065b77ec4f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "85e54bb279fcdba7de3a8af35c3d70d7936ffdbdc9d68f2f60d3d89e8ef115aa"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "90cab71de9d00ca40f711d980d0db635cacb7d1dc62b719f9b8cd4e0e6033c0d"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
