#!/usr/bin/env bash
# Write Formula/abstractapi.rb for one abstract-cli release, from that release's SHA256SUMS file.
# The formula has no `version` line: Homebrew reads it from the release URL, and `brew audit`
# rejects a `version` that repeats it.
#
#   scripts/update-formula.sh 0.1.0 path/to/SHA256SUMS
set -euo pipefail

version="${1:?usage: scripts/update-formula.sh <version> <SHA256SUMS file>}"
version="${version#v}"
sums="${2:?usage: scripts/update-formula.sh <version> <SHA256SUMS file>}"
base="https://github.com/abstractapi/abstract-cli/releases/download/v$version"

sha256_of() {
  local hash
  hash="$(awk -v name="$1" '$2 == name { print $1 }' "$sums")"
  if [[ ! "$hash" =~ ^[0-9a-f]{64}$ ]]; then
    echo "update-formula: $sums has no SHA-256 for $1" >&2
    return 1
  fi
  echo "$hash"
}

darwin_arm64="$(sha256_of abstractapi-darwin-arm64)"
darwin_x64="$(sha256_of abstractapi-darwin-x64)"
linux_arm64="$(sha256_of abstractapi-linux-arm64)"
linux_x64="$(sha256_of abstractapi-linux-x64)"

mkdir -p Formula
cat > Formula/abstractapi.rb <<RUBY
# This file is written by scripts/update-formula.sh. Do not edit it by hand.
class Abstractapi < Formula
  desc "Check email addresses, phone numbers and IP addresses with Abstract API"
  homepage "https://github.com/abstractapi/abstract-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/abstractapi-darwin-arm64"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$base/abstractapi-darwin-x64"
      sha256 "$darwin_x64"
    end
  end

  on_linux do
    on_arm do
      url "$base/abstractapi-linux-arm64"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$base/abstractapi-linux-x64"
      sha256 "$linux_x64"
    end
  end

  def install
    bin.install Dir["abstractapi-*"].first => "abstractapi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/abstractapi --version").strip
  end
end
RUBY
echo "wrote Formula/abstractapi.rb for abstractapi $version"
