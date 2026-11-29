class Edg < Formula
  desc "Realistic test data generator"
  homepage "https://github.com/codingconcepts/edg-releases"
  version "6.5.0"

  on_macos do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-arm64"
      sha256 "7670df1c2fe2dedd9600dc655c2d126b394e4283bec1eaba2bb315a9db921754"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-amd64"
      sha256 "add1bdb39556ebd4d7652deb9ecd93e55542b442d644b4da540ec2dd8dd2a2b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-arm64"
      sha256 "ac4aadcd192ca9337883bf05d20c9d1d6786d9fe7056f1576d728854ffd25999"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-amd64"
      sha256 "8053b3cacd751bebcf8b0f486e90d5895d52c41a003e22f3e53d2c6520155a6c"
    end
  end

  def install
    bin.install stable.url.split("/").last => "edg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edg version")
  end
end
