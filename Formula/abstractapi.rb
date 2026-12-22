# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.6.0/abstractapi-darwin-arm64"
      sha256 "56a246daf5bc3500305ec81e1f146690cfa6225127b1a83cde45c9005d9828dd"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.6.0/abstractapi-darwin-x64"
      sha256 "826e0aa65938cdd7232b79735d182c227b725843f260ffd82e9c86f300cb831f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.6.0/abstractapi-linux-arm64"
      sha256 "105b1baf966d3da61fd47bb2d123d76a80b63c5cdbe77d02e31fb919eeada47b"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.6.0/abstractapi-linux-x64"
      sha256 "6e38f0e3f9ac913e1c17166fe4da75c187cfed54ff8104690ed3e878bd8cde1c"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
