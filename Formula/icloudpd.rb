class Icloudpd < Formula
  desc "A command-line tool to download photos from iCloud"
  homepage "https://github.com/icloud-photos-downloader/icloud_photos_downloader"
  version "1.36.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/download/v1.36.2/icloud-1.36.2-macos-amd64"
      sha256 "69ec835b14ce8c401f3dc957cda4996a8539fa35579ccf33ba09cc157f6bb8a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/download/v1.36.2/icloud-1.36.2-linux-arm64"
      sha256 "6ac7176c8d08a0033a60307f162117a55fb4ec9626b56aadb7b40a5f3e07781e"
    end
    on_intel do
      url "https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/download/v1.36.2/icloud-1.36.2-linux-amd64"
      sha256 "41da4d2148e8aed3ea873f7aaa47535f1406c6d81d9ede53650c535ace89230d"
    end
  end

  def install
    bin.install Dir["icloudpd*"].first => "icloudpd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icloudpd --version 2>&1", 1)
  end
end
