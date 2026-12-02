class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "335.1"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v335.1/murmur-darwin-amd64"
      sha256 "112d11de60bccbe27aa939b49e7ab59b0c7f3802d9af58878fc7b68f04a5af81"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v335.1/murmur-darwin-arm64"
      sha256 "d11edba17d1d44f8cb4a493ff267b03a07113d19f5a9b9171bc12075765640a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v335.1/murmur-linux-amd64"
      sha256 "7083adc0e3349c4a7f8f5904bc8aa6e6a48cf0e6af627405c5bf15f1b88720c7"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v335.1/murmur-linux-arm64"
      sha256 "c3f541a80c4c040dd6bc0d2d169e1986a4f9f6352d772f7c336210341912c5bd"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
