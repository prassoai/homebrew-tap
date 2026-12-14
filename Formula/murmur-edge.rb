class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "349.2+b7ff9f18"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "871876dc0a6e6084d37bc5a90fd6ddb9e1d37b964b0fddee1eb70faf72595d3c"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "542b70ed8c9dec7150b040e3aeddeaa8ecaa8491fdb26a1184b6950334d02ab9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "35d7d6e4aeb0ff865b919904de63dacd3e9210ee404347b2382c8d42a4be3441"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "5cfdcaf2730732b51fa0bbf76de3a6462a6a3f762b929a20bd942a17cc76108d"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
