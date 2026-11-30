class QqmailCli < Formula
  desc "Unofficial safety-first QQ Mail CLI for scripts and AI agents"
  homepage "https://github.com/sixiang-world/qqmail-cli"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sixiang-world/qqmail-cli/releases/download/v0.6.1/qqmail-cli_0.6.1_darwin_arm64.tar.gz"
      sha256 "fd015df8f8f318d4c446aa6b1ad7f887766b46b562e96c50d4119dd86694e98e"
    end
    on_intel do
      url "https://github.com/sixiang-world/qqmail-cli/releases/download/v0.6.1/qqmail-cli_0.6.1_darwin_amd64.tar.gz"
      sha256 "9d8a3997d962d22f6d9840e17c32401767ca493d8b34d1005657a18495170862"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sixiang-world/qqmail-cli/releases/download/v0.6.1/qqmail-cli_0.6.1_linux_arm64.tar.gz"
      sha256 "a6dcb81c78153642afe5b0b3ef7a018b1e65f28535a28faa37319fd7e614a0b5"
    end
    on_intel do
      url "https://github.com/sixiang-world/qqmail-cli/releases/download/v0.6.1/qqmail-cli_0.6.1_linux_amd64.tar.gz"
      sha256 "11a8d75a58557485d226149ae93688a9c0dca425f1a198d8d3b784800f21f523"
    end
  end

  def install
    bin.install Dir["qqmail-cli*"].first => "qqmail-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qqmail-cli --version 2>&1", 1)
  end
end
