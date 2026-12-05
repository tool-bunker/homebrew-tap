class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.16.0/code-buster-macos-arm64.tar.gz"
    sha256 "5d01dadd981e1b8e799a169ed92c3c8f95f6c2da01b89962fdfc02b7667d880d"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.16.0/code-buster-linux-x64.tar.gz"
    sha256 "5cc9e8d94b31d47e98dc2c8ec86f16f67967d3d1e4ad49327d23141fc79fd60c"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 0.16.0", shell_output("#{bin}/cb version")
  end
end
