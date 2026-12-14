# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.0/abstractapi-darwin-arm64"
      sha256 "b613d0fb324f8b6f911b502d863e7d696ecb28adb48b3b44c961d40860b0e687"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.0/abstractapi-darwin-x64"
      sha256 "2be3829df56b1acd3b4edcfb09f11c87b976820c0bdf2c3c77c771222fbd1812"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.0/abstractapi-linux-arm64"
      sha256 "f04f2d72692b0e1ab9af3bb4a2040a69603072c247f0d440d307798b23bb6410"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.0/abstractapi-linux-x64"
      sha256 "07786522fd60fef6d00d4d8c04d54d1d55f3cd3b5f5d9d57c1b13cdf859e86c3"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
