class DragonwellJdk21 < Formula
  desc "Alibaba Dragonwell - downstream distribution of OpenJDK"
  homepage "https://www.aliyun.com/product/dragonwell"
  version "21.0.13.1.14+2"
  license "GPL-2.0"

  on_linux do
    on_arm do
      url "https://github.com/dragonwell-project/dragonwell21/releases/download/dragonwell-extended-21.0.13.1.14%2B2_jdk-21.0.13.1-ga/Alibaba_Dragonwell_Extended_21.0.13.1.14.2_aarch64_linux.tar.gz"
      sha256 "6821e3ed2f4c1a86648221f41c0b41484fcded744d4400ca64a13001080c8145"
    end
    on_intel do
      url "https://github.com/dragonwell-project/dragonwell21/releases/download/dragonwell-extended-21.0.13.1.14%2B2_jdk-21.0.13.1-ga/Alibaba_Dragonwell_Extended_21.0.13.1.14.2_x64_linux.tar.gz"
      sha256 "67f5b71375c1b4ed6b3481dd6b590e15c7e0f60663639e687229a7317ce9ca2b"
    end
  end

  def install
    bin.install Dir["java*"].first => "java"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/java --version 2>&1", 1)
  end
end
