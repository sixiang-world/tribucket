class Krillinai < Formula
  desc "AI video translation and dubbing tool powered by LLMs"
  homepage "https://github.com/KrillinAI/KrillinAI"
  version "3.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/krillinai/OpenCreator/releases/download/v3.3.5/KrillinAI-CLI-3.3.5-mac-arm64.tar.gz"
      sha256 "0ba00d4a8725284719a045877c68b9d28c2cc3939ccc929db22c682e326501e7"
    end
    on_intel do
      url "https://github.com/krillinai/OpenCreator/releases/download/v3.3.5/KrillinAI-CLI-3.3.5-mac-x64.tar.gz"
      sha256 "53397f9218a0f84917896a0506125758c6dd65009c56a7774c6430407e2e82aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krillinai/OpenCreator/releases/download/v3.3.5/KrillinAI-CLI-3.3.5-linux-arm64.tar.gz"
      sha256 "d5ff8ba7491e3c65f027bc9c052d5f7ae7fa3fe89a0e3f30c2b0a257d6fde1e9"
    end
    on_intel do
      url "https://github.com/krillinai/OpenCreator/releases/download/v3.3.5/KrillinAI-CLI-3.3.5-linux-x64.tar.gz"
      sha256 "3c6d3848df643188ba9574b6d9ec5fb7206133adad2c91f3a8f40d9ac966a5d6"
    end
  end

  def install
    bin.install Dir["KrillinAI-cli*"].first => "KrillinAI-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/KrillinAI-cli --version 2>&1", 1)
  end
end
