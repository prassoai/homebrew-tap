class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "355.20+e7910e26"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "fb8c00adcb40f9b81cd1fcf607fa1e842a6fd6c8f8442cf981765bb7c8fa80fe"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "68c9d8457ea2e5bbc9a8dee980d2c982da9d7d5bf4b3e4a21af1bb963d2bc057"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "2c6736e1e6d2dfd7505ed0bd1646d1923665299870a57c27dd00fe252e780c1e"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "36847677c6cc9557f914bf44eb2dd6b75232ade64dc571cf6a77fd7b609cdf16"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
