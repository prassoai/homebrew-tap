class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "344.0"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v344.0/murmur-darwin-amd64"
      sha256 "7bcc848258a4a4a7ae6980732f4ea4078a0fd23bdad8c103c50dfb5a203abd1a"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v344.0/murmur-darwin-arm64"
      sha256 "d15e8ede75d940b15309d7cb5d93202473139602383e73c7290b1795192d495e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v344.0/murmur-linux-amd64"
      sha256 "2c9dad2e4e4f57b00570233213c088c085ac02a88f5d9f60fdc44535b6f0ee24"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v344.0/murmur-linux-arm64"
      sha256 "5af47f7bd0661ec7beb1ed3e1eb1d73d2f3ebb07cd03ccfa57496bd2f658f7a7"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
