# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.5.0/abstractapi-darwin-arm64"
      sha256 "6f45ad6a8ae969479604cbe0594107e3f29caa80a3ea23fe78e865fc39ca3ee6"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.5.0/abstractapi-darwin-x64"
      sha256 "6f9cef98647a2eeccdec43983b957c3da65f036a876c42f00b3fe30678bc2ec4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.5.0/abstractapi-linux-arm64"
      sha256 "6b874a889c545fa7e41ca2bf3bc06f5a2f00cd9d10c69e31e598acd02d7ccd0c"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.5.0/abstractapi-linux-x64"
      sha256 "58ef4b4bff25175d68e211f43ba9d79fa6d63d4d466db5cebf19f91465290052"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
