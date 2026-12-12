class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "347.5+e4047f38"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "5009f7eca0a0ab93ea1734cb7cb3fe3cf0f32727c343aed85a127060504d10af"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "cdaa2e69d6c349a0b8c77ac88ffdcdd28d8e674de411ddfb358e42b3d3a64b61"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "40ab77ede10c78d5d1c6ce7f853b7867c825ce5707a8712a62ce807e618ff763"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "00e89fd9ee9388a3b2c830f2ec5201ee10f5003b6d3828a8da9d9d7c3b7f0b9f"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
