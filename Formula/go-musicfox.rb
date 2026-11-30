class GoMusicfox < Formula
  desc "Terminal-based Netease Cloud Music client written in Go"
  homepage "https://github.com/go-musicfox/go-musicfox"
  version "5.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.2.1/go-musicfox_5.2.1_darwin_arm64.zip"
      sha256 "d5e9c8949094a9ac3d98b2fffd72f5579fabff8f20bde924e1b4f0fce5eb6ec4"
    end
    on_intel do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.2.1/go-musicfox_5.2.1_darwin_amd64.zip"
      sha256 "fb97059a69d59d3e7b1850e1eac3974f59d0f4c993c624327a76d30a7a289e06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.2.1/go-musicfox_5.2.1_linux_arm64.apk"
      sha256 "ed5f3491f6a28c208db0b080b2a0273e0958b95641556dc1362d389cfa010ea3"
    end
    on_intel do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.2.1/go-musicfox_5.2.1_linux_amd64.apk"
      sha256 "4ae7116969daa63fd73d9404f97c352ae2897c1f01ca24dbe1a2e716499a09ee"
    end
  end

  def install
    bin.install Dir["go-musicfox*"].first => "go-musicfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/go-musicfox --version 2>&1", 1)
  end
end
