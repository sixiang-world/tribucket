class Axonhub < Formula
  desc "Open-source AI Gateway — call 100+ LLMs with failover and load balancing"
  homepage "https://github.com/looplj/axonhub"
  version "1.0.0-rc.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.6/axonhub_1.0.0-rc.6_darwin_arm64.zip"
      sha256 "fc6db53575bd841ff103f9d7791d6b969042a9ea6acc4af4b58726edb6f4d913"
    end
    on_intel do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.6/axonhub_1.0.0-rc.6_darwin_amd64.zip"
      sha256 "e2d17f63a3197aec9ca6d8788e5b671a172ee03141148e8d1e6b4782d4037d86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.6/axonhub_1.0.0-rc.6_linux_arm64.zip"
      sha256 "05e8be7146770e7ee0bf8a9075d964aaaa6417ebaa7ad431af0f226004fe1269"
    end
    on_intel do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.6/axonhub_1.0.0-rc.6_linux_amd64.zip"
      sha256 "3e195345a3496f6a8e7ef3708f42d29d34a91530cb7dec3aebece27121947df0"
    end
  end

  def install
    bin.install Dir["axonhub*"].first => "axonhub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axonhub --version 2>&1", 1)
  end
end
