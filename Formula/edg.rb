class Edg < Formula
  desc "Realistic test data generator"
  homepage "https://github.com/codingconcepts/edg-releases"
  version "6.6.0"

  on_macos do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-arm64"
      sha256 "f980d7e3e0c28f522aa502e1bd4957d39d3ab3a85e3afd9a3a367ebce75e974b"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-darwin-amd64"
      sha256 "a59ee08ed5428680f42d5fda23e6cd1ea039107e9a194dbcc8fc5b546c7b4a68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-arm64"
      sha256 "b93416f6c4d7bd92a53bcf9541ad784eb30a7e2803909e72e89d2727ba100e3f"
    end
    on_intel do
      url "https://github.com/codingconcepts/edg-releases/releases/download/v#{version}/edg-linux-amd64"
      sha256 "b99fe0df31c135db701da800926d83f85d25d650ef64064007bfe6ff00ad1c36"
    end
  end

  def install
    bin.install stable.url.split("/").last => "edg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edg version")
  end
end
