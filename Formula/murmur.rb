class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "336.5"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v336.5/murmur-darwin-amd64"
      sha256 "550b5b886c1c030f91dfd178e0f3a45298007b86148c78f514c6e825631dc348"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v336.5/murmur-darwin-arm64"
      sha256 "c62bd4b00f3049e8a886a1df5e320747880334a12afe71faa87d18c7097244c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v336.5/murmur-linux-amd64"
      sha256 "59cdd88bc52e7856c1da9be582b83eb59d943290cebfa349986f417cc712cf0d"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v336.5/murmur-linux-arm64"
      sha256 "9af28f69d6d0c9c7a7fd76d4726019ecb1870191d508d8a8bc240b4c9cc54f86"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
