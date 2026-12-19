class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.1.0/code-buster-macos-arm64.tar.gz"
    sha256 "fcc6cc51c6adef982efd04e946bf62a751997f260e0e941c54a309992cc92b27"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.1.0/code-buster-linux-x64.tar.gz"
    sha256 "b7c504935c2837ce5b296778fb9f52eba171785daf27b1ce4840e29939c5bdc2"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.1.0", shell_output("#{bin}/cb version")
  end
end
