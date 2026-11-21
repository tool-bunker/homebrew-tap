class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.14.6/code-buster-macos-arm64.tar.gz"
    sha256 "15687c66637e8bc2dd7f8c2810767d0d607eac6697b8658dcbcf395e8cff837c"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v0.14.6/code-buster-linux-x64.tar.gz"
    sha256 "43981cdcb1887c043902ca02a6b3219ac10c8cb1591dcd7bad122d4c28b3de57"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 0.14.6", shell_output("#{bin}/cb version")
  end
end
