class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.0.0/code-buster-macos-arm64.tar.gz"
    sha256 "533e549e35e91536d40c304e8232101da5124ae255900522c637c30838c7cfb1"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.0.0/code-buster-linux-x64.tar.gz"
    sha256 "5f436d20d13af1db55aef5f2327613809ee7000844f272ca2710fdcb7da7533a"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.0.0", shell_output("#{bin}/cb version")
  end
end
