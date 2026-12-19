class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "357.1+d3d43ec8"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "38e3a5fa877769fe6a4ff6e9e6ae1cce8c7053bffcf15c17e37d5f78b55ae7f5"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "13c3dd9ae729f2bbf2eb6be252ae30dcb7b54216ef4a33fdfad00f4da3b2e60e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "7ecb606f21fe8435a75750ac9d2a4b76cc9d4f61bc132e35023f29cf3a51f4e8"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "d34f338e8d0ba90256d6f65cc63966073e8dc32333e17b84847a3c80aa818d3c"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
