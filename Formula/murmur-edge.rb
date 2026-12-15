class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "350.1+fb8828c3"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "2376086a36aabf14a4d0653a09211ad6b7cf9bcda2d7bb0f8eda1b34960bf66d"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "ffb8dae9737fef7c6acd2833de42030bca1f2240f3c777b32c16ac2e81e24f24"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "fdf771f6f64be91c8d579dca666c264d5bd49c90e4ba05fa84ceb6be33e4bfd5"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "0621bc60c23bc1e7cc78b71da0f37c7df6f3472dd5bc6f1d14d17dd013dd1dc8"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
