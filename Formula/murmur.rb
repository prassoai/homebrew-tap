class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "346.2"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.2/murmur-darwin-amd64"
      sha256 "de38f644003e74ef0e243fda9746b2cdc60bf31d051078dddb2c7688163ddaa1"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.2/murmur-darwin-arm64"
      sha256 "341ea44ec9f042b7170197fb3be3cd1fd1bc0897c0e363498f395f6f968d1d5e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.2/murmur-linux-amd64"
      sha256 "2d2340e607db9213ca4bdb18ea95d5967b6f5f2cf01877c58c74eed68428e562"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.2/murmur-linux-arm64"
      sha256 "11dd12e584a16864ff5f82e05651f5d53205d3c4958be6c1a46d290a2edcbe0f"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
