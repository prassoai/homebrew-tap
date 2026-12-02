class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "336.6+03fe015e"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "6201bad9ffeecf9fb4700a4b94fd1ced679d78ff1411ed8fad98d8f2ff97e78e"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "672ca79361e1001fdc433f8caaf08d21234b0fcd75e84b3a2c3f8752bf7ede92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "37aa10ae0fb07295494bbab555273aba6de18154a2ccbd32f50e6ebd7dc0965f"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "2f155016e06dea23e1916af2f80c0cd77ec3d5e1aff83123c3d6f4a5f1bc8e07"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
