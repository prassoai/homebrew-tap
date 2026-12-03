class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "338.0+d4f92621"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "595664cf6ab71c1fe8e110b1b1a667fb6a18f3f9e1fcc2800bc2c36341b8bbc3"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "00fa63357ca83ec4fb74bb87a520dbf5fcb658fa7a56d2c81bc6db97727f2b38"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "8fe8c457cd7a6d39b52bdd9d0ebc52d53e7b3773086d6bbe6fc1ea1399feace3"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "e9e8f8bf24dcaceb1c4422f76c12669ef246df68a42e5b3c83823b221f550650"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
