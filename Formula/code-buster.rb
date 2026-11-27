class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.15.0/code-buster-macos-arm64.tar.gz"
    sha256 "205653b26fcf2d4c0b349ccf76b7c950a492669a399cb3e2d0a43c68755c275e"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.15.0/code-buster-linux-x64.tar.gz"
    sha256 "971c9d1a1ae96e63b8a4ad0102cb4396a8973b5e6c9a6096b188738f82cfe20f"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 0.15.0", shell_output("#{bin}/cb version")
  end
end
