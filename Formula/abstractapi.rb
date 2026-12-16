# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.1/abstractapi-darwin-arm64"
      sha256 "87e35aab2df0a61c7d7ec89b0fc82c5deddf7a1b068ca2f9c2f8b9ecc016ab03"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.1/abstractapi-darwin-x64"
      sha256 "a17aa25d670da72caf8949cd6e9c66e343536cc01112df11dc0d5feb16272526"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.1/abstractapi-linux-arm64"
      sha256 "f7423fb7bff01e7313e1f051890b10bc9d00ee73b20f11e8ba4801cde747d403"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.3.1/abstractapi-linux-x64"
      sha256 "8b686faad76efa11a60601eaf5d373acc3770ac2dc44ce253dca4ad81cf47159"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
