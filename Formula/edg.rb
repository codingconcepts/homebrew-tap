class Edg < Formula
  desc "Realistic test data generator"
  homepage "https://github.com/codingconcepts/edg-releases"
  version "6.3.0"

  on_macos do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-arm64"
      sha256 "3235f0539d02eedc5ca4d4921f8257e2acf3e0051fb804b63e0201023edfa3e8"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-amd64"
      sha256 "90ce50b15455ea3bc6d1e3f2ac76d0ae6c521cf337df29cff73d65791c1570be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-arm64"
      sha256 "cf72d465a35bea895bf0a3a4d10389183d196b5d09ff74f72f2116cbfe4b27ee"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-amd64"
      sha256 "4d4b22cbb4ffd859c9e1f13532ecbb4cc082e8deb8c02f5a39fe791630ad1a01"
    end
  end

  def install
    bin.install stable.url.split("/").last => "edg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edg version")
  end
end
