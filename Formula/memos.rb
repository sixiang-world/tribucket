class Memos < Formula
  desc "Open-source, self-hosted note-taking tool built for quick capture"
  homepage "https://github.com/usememos/memos"
  version "26.11.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/usememos/memos/releases/download/26.11.3/memos_26.11.3_darwin_arm64.tar.gz"
      sha256 "bfb9a69d71b109bac9d5f4f5240dfe3610ddf35fff02f8fdcceceb0ddaf4d458"
    end
    on_intel do
      url "https://github.com/usememos/memos/releases/download/26.11.3/memos_26.11.3_darwin_amd64.tar.gz"
      sha256 "086612418537586ee8cecab1f3c162a4c2d6c889b5b9fbfbc0ab780a060fb53d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/usememos/memos/releases/download/26.11.3/memos_26.11.3_linux_arm64.tar.gz"
      sha256 "96a31f7a22a30b2a1164b3242467fdc1c2f21b0342599b5337b91729a04793e1"
    end
    on_intel do
      url "https://github.com/usememos/memos/releases/download/26.11.3/memos_26.11.3_linux_amd64.tar.gz"
      sha256 "971f68a2ecd5ab97a42d058deec8b2e91a52eb43de7d3128b16b7b04fa5b5590"
    end
  end

  def install
    bin.install Dir["memos*"].first => "memos"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memos --version 2>&1", 1)
  end
end
