class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.0.1/code-buster-macos-arm64.tar.gz"
    sha256 "ad0d46df7c09429d4f22f6f86ea599f05924d0ed47ef31cd70d09b8976158021"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.0.1/code-buster-linux-x64.tar.gz"
    sha256 "f94cac5492327870238c7fefe47294ad8611cab2712a588a7fd12327f2de0562"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.0.1", shell_output("#{bin}/cb version")
  end
end
