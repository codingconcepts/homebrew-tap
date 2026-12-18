class Edg < Formula
  desc "Realistic test data generator"
  homepage "https://github.com/codingconcepts/edg-releases"
  version "6.12.0"

  on_macos do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-arm64"
      sha256 "2efa9c47f3d49c684b2dca8c82c36da79ab745ba3215bec6a9dbfe54e5718e4c"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-amd64"
      sha256 "c81a02d1ee3f37a21c93bee399336f24f965248df1bf2722a6335d064023def7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-arm64"
      sha256 "11ba10e454c92fb1094535f391c02f4a25f9558f0b9efe32d72f85a1e7fd5c9e"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-amd64"
      sha256 "9ab3090cfb4f0b00a11f29179f84a6eff0d532360e7edeb56c0cc0edfdb2b195"
    end
  end

  def install
    bin.install stable.url.split("/").last => "edg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edg version")
  end
end
