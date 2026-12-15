class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "350.2+271cd290"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "12bb9bb6de7d9bf2eb58c1d1f0e3da40405996af2fb29e4c42fa613210820775"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "57e6890f16bcbf6e6096e1f8df38e4cb9c5f9c05abfdef5d3239287e31d01367"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "41f10c6d13a34e6856f5d99c5586211d37b5e2bb18f384f7d3e76944f9afae26"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "8d0b18d03ab187c0645b57b5b17e5c9d86e3f2201e3fee9ddb5a3d087c14069a"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
