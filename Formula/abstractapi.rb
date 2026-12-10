# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.2.0/abstractapi-darwin-arm64"
      sha256 "f410013c6924e1ea8fc756f6a4785c99f0fef4b8de799f9ed7f7c64808f6fe19"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.2.0/abstractapi-darwin-x64"
      sha256 "215862fa674766fd2334c5bf78d1cfcd38de4f1d66372445b0e6dcd038ae1a6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.2.0/abstractapi-linux-arm64"
      sha256 "97e6d5563f2a230259581721e53c2865025a4b240c753c574b0431a4df7bed86"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.2.0/abstractapi-linux-x64"
      sha256 "2ca73998cc02d24c34dd8a2bde925fcef11b9d851a896f2d9f452fe9e546ce38"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
