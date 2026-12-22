class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "361.31"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v361.31/murmur-darwin-amd64"
      sha256 "855f7ea2bfd182d1cd9b81b53ca7bdde82661ce3a0b44a90eeb0dfd7210460af"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v361.31/murmur-darwin-arm64"
      sha256 "808d4f943eb101f20381a7d30bb3a49e63933a5d5f057ce2b08f6937e15628cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v361.31/murmur-linux-amd64"
      sha256 "916f6ddbeea64677c60423972a378875d1c8266b9e1f84ee5af287329130ca88"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v361.31/murmur-linux-arm64"
      sha256 "f0ce8f21d70263c2afd8370de3f2353258e944107dcfd35c42d64c7e88ce6378"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
