class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.3.0/code-buster-macos-arm64.tar.gz"
    sha256 "85c03abf8c74f9899d7babe22acd2719754dfe18abcb757a8b27777c6d3849ae"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.3.0/code-buster-linux-x64.tar.gz"
    sha256 "11f144dee21c78c2209afe9f7861cf2bbd204a3bee026234f95a5ed7477642a3"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.3.0", shell_output("#{bin}/cb version")
  end
end
