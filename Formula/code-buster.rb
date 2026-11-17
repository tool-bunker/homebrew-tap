class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.14.5/code-buster-macos-arm64.tar.gz"
    sha256 "fff255322b6edf146c7f7af63943c96b3882bb698457c79ec48d524809ff92fe"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.14.5/code-buster-linux-x64.tar.gz"
    sha256 "13f4b68a20641994d53ecd54a252e0d3b2143eab7aa4935c8f1c8274b76ca807"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 0.14.5", shell_output("#{bin}/cb version")
  end
end
