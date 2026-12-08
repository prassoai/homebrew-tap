class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "343.3"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v343.3/murmur-darwin-amd64"
      sha256 "96f0918f20251a65161b72ec6a32a94cf55a6eca623dbd4dc8f65b3744803dc0"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v343.3/murmur-darwin-arm64"
      sha256 "d974402a33a1c873df8a6e71c5002ae2cb6ed00e101f3c5a50f7985970a614b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v343.3/murmur-linux-amd64"
      sha256 "0a405c57837c783d590ee62e83f2ad3b32d810006326d2052bc081ba87358ea4"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v343.3/murmur-linux-arm64"
      sha256 "caa0282ca9dfde6201f95b3a3cb93d44b40c7184f1e0f3a95ac94d8f99de8bef"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
