class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "353.10+c7e17fe1"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "22631f9535dce4cb917b9fd8b2ae0d26a4d481f771f49ce5b76bc640fbff6660"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "4da5a04fc26aa2f0b4ad8d4f6bb912b57ac04dcac66bfb62b34fd1bd8439a87a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "6b721ad4a0db2b9c967f4a3cf716536feff4be7c4529c44e3683572e2adb7029"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "f7e53c0e0fd6bf75ef8771517958e1bbd54f355416cfa356b5d2f686e3d745c9"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
