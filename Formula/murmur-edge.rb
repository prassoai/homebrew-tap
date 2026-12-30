class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "372.88+6f5e1a5f"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "6a8074471bdf3fbf0cdafe9550c0589243bf25d1901aadb709090b3b608a97dc"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "a51e5e18d5ff1e80483ea76b967d62ea5e7c51aa5c2f571f9a6218f1041bdd68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "38c8fd6da05adf1d6c0beeec37f6a5f9c2e9340e9ba2979958178e59e7062451"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "7eef52a79e0d71588cb5366a1ccd5697ec5ef44584bfc5d91a7d2c60b895a229"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
