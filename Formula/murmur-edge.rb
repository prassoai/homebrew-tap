class MurmurEdge < Formula
  desc "CLI for the Murmur agent orchestration platform (edge channel)"
  homepage "https://github.com/prassoai/murmuration"
  version "363.35+fdf0cc74"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-amd64"
      sha256 "05a7612fd1aaf1e065f768556535074f3bb8a9cd12a31ad529fff4a3bb033b25"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-darwin-arm64"
      sha256 "766b58bc709fbacf32f58786e85c0470ac5b3fad4c6e2dae5ef015654d69cb98"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-amd64"
      sha256 "ebe0e2080c75d7c5ecfdb213bbf6eea07a69f7503ab67d59190ec44fe8bce261"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/dev/murmur-edge-linux-arm64"
      sha256 "4ee6c085d851c4348dd6bae191d0a1b631f5f80f800288087dabf6db2a1d4b6e"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur-edge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur-edge version")
  end
end
