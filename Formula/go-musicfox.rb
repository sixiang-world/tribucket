class GoMusicfox < Formula
  desc "Terminal-based Netease Cloud Music client written in Go"
  homepage "https://github.com/go-musicfox/go-musicfox"
  version "5.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.3.1/go-musicfox_5.3.1_darwin_arm64.zip"
      sha256 "20ebff7a79f3e257224e419a6fb585a565bbc05ae2d0b13add323768c3f9b3ce"
    end
    on_intel do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.3.1/go-musicfox_5.3.1_darwin_amd64.zip"
      sha256 "d7e250115b58b94d36ea36e4d154f2071f8a1ec7f5b4d5191de52972267ad47b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.3.1/go-musicfox_5.3.1_linux_arm64.apk"
      sha256 "12e6a18089ad70b06df3d51110dd2b02c2e5158099f14105820e4fd495d1c015"
    end
    on_intel do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.3.1/go-musicfox_5.3.1_linux_amd64.apk"
      sha256 "ec80430f7a4b6fe79c0dc77739d2feed12bcefe3c194f0647038f25afb8395c2"
    end
  end

  def install
    bin.install Dir["go-musicfox*"].first => "go-musicfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/go-musicfox --version 2>&1", 1)
  end
end
