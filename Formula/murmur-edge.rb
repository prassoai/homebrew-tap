class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "358.9+03477e60"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "63d1eb93f1b1e71d1b5b3ace68e6b48f9c1109e4c453e99a7d3b6a8a5f20cf39"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "8aaf93841844430e505b498fdc084c10b19eefc80649c2c70df46ae31763afb5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "09d0bf3ac2d3b01082fc4e7c40f1a75960d781eb41f6aeeba7f90c87ebc4983a"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "b6f3dff03b91e8d773a30ece3fe5d7e4804c02f4e6bd8a3dc5b2e98f2f682d42"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
