class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "340.6+7a0d23a4"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "65b5b94e77f74e9fdd21664709e3d06b0b58b2f8c6d8f75500b6115e7bdc217b"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "52b771a0619700bf7e99a1bc452dde8c1e72fcbe2e14e1e2e0caef4006840904"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "fa34d78a4d4ee0a2ddf91712b2b5dab4bb58a37c32d3c589bcca0ec8ac4e1875"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "12c6b376bec3a27463ab51c789fe20f51a94f99c7841cba8eb613fe07a8f4c8b"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
