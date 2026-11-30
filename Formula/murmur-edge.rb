class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "332.1+34409cd4"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "b31e857e0f85da4aab86cd5ad07dcb7f5ecfed64c4f80f2f51f2d192a52c388f"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "7a1f7cb6a7e5fbf5f466da14523ad1b27d30f8898cbd30060fc020c1e8f9a3ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "367ac9452a3969e7e0e182bda4c32ea1a5e0ee404b3ce29ec9cd9d6dd130d005"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "9360a0784cf1d608b8638baccba03086ef4c397e09f7b87009e4ce75b2c1d23f"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
