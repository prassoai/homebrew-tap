class Murmur < Formula
  desc "CLI for the Murmur agent orchestration platform"
  homepage "https://github.com/prassoai/murmuration"
  version "346.3"

  on_macos do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.3/murmur-darwin-amd64"
      sha256 "e1849550bd53299dfae9abaec823114b63d6a5c49ebe2766df987829415e8e0b"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.3/murmur-darwin-arm64"
      sha256 "57dde4e550eed13f6a39588757f5c8cbbd124186efafeb06f8d59a9ce134d85d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.3/murmur-linux-amd64"
      sha256 "6d3fb39ad460d04c82c05068fc614dfd3272c414246b1c0ebc8e2e1946a5a3f5"
    end
    on_arm do
      url "https://github.com/prassoai/homebrew-tap/releases/download/v346.3/murmur-linux-arm64"
      sha256 "970af68214c89c4dcfa51b1de3748936431ceb108291b3313d7f96384d10e38f"
    end
  end

  def install
    bin.install stable.url.split("/").last => "murmur"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/murmur version")
  end
end
