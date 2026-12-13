class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.0.2/code-buster-macos-arm64.tar.gz"
    sha256 "eac14fa94c03984b938f936c42a7eac7d291da7928f622752ae929339ac07228"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.0.2/code-buster-linux-x64.tar.gz"
    sha256 "8a62e3d8ab9b46a0d65396e1f4d51a03a8ac3ee3a60a7e393598c81ab287743c"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.0.2", shell_output("#{bin}/cb version")
  end
end
