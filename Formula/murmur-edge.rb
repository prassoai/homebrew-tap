class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "367.48+f50f9e32"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "de5d69a1a654b62d2af6dcb2989739bcc3dd7b4ecb56c0d9a6ff0fc64862e9ee"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "9e69ed6fea4627aa1777d4fe77bb7d3dc5e00e44b583aa989363d335dac4fa83"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "9a98d4280ab5295fdf7d62ce3b9c05ec9f6a521ed0d6ab6a913bba8eac386cc5"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "c79827cb7e196bad5d0d26f9d9ba01a327885dc9b9b3a3ddd2d8f900a7c9a03e"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
