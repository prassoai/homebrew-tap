class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "340.7+2d6fa713"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "0f960b92bf78dcfbb6dd5d0fdf433523c3dfad5457e83d7335d765d9cbe256c8"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "b689aeac408d2fa5cbc9f4d9828a993bd60fc4630ce92f0ac8607236c2fcaec8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "b00895e2638c034c1d9827f18ac146e2f75b13d1f2b12e75e95c79d9beb7df1d"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "1d2c8fa1c15c82ea4a72f7e6246cda9d0e5a5a123c474d5d508d2cb3df8a8c63"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
