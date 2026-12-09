# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.1.0/abstractapi-darwin-arm64"
      sha256 "c48e49e211233befe2cd26aa3b1d879697e3fe4c9798f828852d06a241ccbe33"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.1.0/abstractapi-darwin-x64"
      sha256 "d453ddb8ff86d74ac6e2815c67bda55f8098aa24dbda073615fb685d3af4f932"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.1.0/abstractapi-linux-arm64"
      sha256 "931cfd24e13688b77e968a08267ccd4e2754af0e146ce5b1d59ab73209a2baf7"
    end
    on_intel do
      url "https://github.com/abstractapi/abstract-cli/releases/download/v0.1.0/abstractapi-linux-x64"
      sha256 "bf00b4edd6f4dc2401a742126ed89d700f0e8acef415ebe4c6648d2b160cfd77"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
