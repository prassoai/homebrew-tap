class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "355.14+e7d45f8e"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "a0e0f30bb4938ae8c724e5cd82c89ba6927b81d9234fee851a6fc13695c1e458"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "16db28b2eeca49bdc6cfaa8e8dd56da74c93fd5d37c3b23d17ac743ff17536da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "cce06cc307a271d60c3e431fccbcdcfa4b625ad83044f3a5c6669c0bb9435f75"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "a35f37533fc5a9ec1c4deaef7b7027dc9ff480e0f8d15d7ed7411bfbebb41489"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
