class GoMusicfox < Formula
  desc "Terminal-based Netease Cloud Music client written in Go"
  homepage "https://github.com/go-musicfox/go-musicfox"
  version "5.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.4.0/go-musicfox_5.4.0_darwin_arm64.zip"
      sha256 "25731e151df26cd99e1d75f95b2b5e8e267b234c4da6db8d2f91292a5178dbb8"
    end
    on_intel do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.4.0/go-musicfox_5.4.0_darwin_amd64.zip"
      sha256 "e0c7d534e0a931f29dbad3fac1bb4765dcfa60fafe30871dd1be0a05e1a78077"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.4.0/go-musicfox_5.4.0_linux_arm64.apk"
      sha256 "183f47deb4e7e88772c438d555b107e733d6f4190e2f485c5219fb245b781a45"
    end
    on_intel do
      url "https://github.com/go-musicfox/go-musicfox/releases/download/v5.4.0/go-musicfox_5.4.0_linux_amd64.apk"
      sha256 "816369e88e4c9c9a74a3244df144a600b88e663fd35d9829f188cdc961d54ce2"
    end
  end

  def install
    bin.install Dir["go-musicfox*"].first => "go-musicfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/go-musicfox --version 2>&1", 1)
  end
end
