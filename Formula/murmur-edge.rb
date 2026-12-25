class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "367.48+198e11b2"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "9c18bffbc4b75c6208a63e470d11ada81dfd1a4b4284eefe18d90aa19fb55798"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "d0881ce84557aa5e9f4ddf71dd53702a0b3ac28c9d4105a8ae8cf5fc3cc03026"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "075e1be3f6ba7e6c7bde433226a0f527ee2f291a1949be8cf0e5c626c90c3111"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "6fa4cb56aec3f6162f9e098c157e4fe8315b89d93ff13020b898e8cf40aefd70"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
