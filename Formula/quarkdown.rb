class Quarkdown < Formula
  desc "Markdown-to-PDF/document engine"
  homepage "https://github.com/iamgio/quarkdown"
  version "2.8.0"
  license "GPL-3.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgio/quarkdown/releases/download/v2.8.0/quarkdown-macos-aarch64.zip"
      sha256 "2fda73dab8e883198d31fb0c28a5c9446ebbb9fd65f8a611fa9d860c23a1b6ab"
    end
    on_intel do
      url "https://github.com/iamgio/quarkdown/releases/download/v2.8.0/quarkdown-macos-x64.zip"
      sha256 "bda4e242ae679adae42a12b5064a8c2d662ac4bf923ac30b482adf6b016f190a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/iamgio/quarkdown/releases/download/v2.8.0/quarkdown-linux-x64.zip"
      sha256 "6e16b104e04166c54c4308b74eefee5c3b2306bc0eb759094b1730323c52799a"
    end
  end

  def install
    bin.install Dir["quarkdown*"].first => "quarkdown"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarkdown --version 2>&1", 1)
  end
end
