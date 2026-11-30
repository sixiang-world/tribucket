class Icloudpd < Formula
  desc "A command-line tool to download photos from iCloud"
  homepage "https://github.com/icloud-photos-downloader/icloud_photos_downloader"
  version "1.35.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/download/v1.35.0/icloud-1.35.0-macos-amd64"
      sha256 "4831021aeb5bd42dfcf8bb275022b6687599f2c49bf850779ca7f411a4de95ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/download/v1.35.0/icloud-1.35.0-linux-arm64"
      sha256 "d0843286d96bb329f4a1613cd6013eade200bf22a6d6eb22573454a733dddd6b"
    end
    on_intel do
      url "https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/download/v1.35.0/icloud-1.35.0-linux-amd64"
      sha256 "9c27f33ba6bbbe57dc32971bdffc84d2bd22ac14259039ff276da07f75ed662c"
    end
  end

  def install
    bin.install Dir["icloudpd*"].first => "icloudpd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icloudpd --version 2>&1", 1)
  end
end
