class Axonhub < Formula
  desc "Open-source AI Gateway — call 100+ LLMs with failover and load balancing"
  homepage "https://github.com/looplj/axonhub"
  version "1.0.0-rc.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.5/axonhub_1.0.0-rc.5_darwin_arm64.zip"
      sha256 "7bdf1541e6d1d7430f5277049fc5d76282cd93615de85465be2430b2f49d70c7"
    end
    on_intel do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.5/axonhub_1.0.0-rc.5_darwin_amd64.zip"
      sha256 "1f98b15f6c3476ab93359c71b7cff3eb3f95d44a36f59df7a3acdd4f5f2136fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.5/axonhub_1.0.0-rc.5_linux_arm64.zip"
      sha256 "6ded5fd2cd129fb2eb1c935bd753c9423d251491f4344ce7aaab86cc633be08e"
    end
    on_intel do
      url "https://github.com/looplj/axonhub/releases/download/v1.0.0-rc.5/axonhub_1.0.0-rc.5_linux_amd64.zip"
      sha256 "537512fe17c01ad917d702c12de33386563df2d3f1ffd6f4cf96bb26fd3ed3d4"
    end
  end

  def install
    bin.install Dir["axonhub*"].first => "axonhub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axonhub --version 2>&1", 1)
  end
end
