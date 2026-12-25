class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.2.0/code-buster-macos-arm64.tar.gz"
    sha256 "d0908bb406e8aa68870f094aad274786f323658f46f63a3d4f7e7948c542eb1c"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.2.0/code-buster-linux-x64.tar.gz"
    sha256 "ef36315c22c427d3e987a671ad5f067df8085d92ecdcff6ee250a2c756be97dc"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.2.0", shell_output("#{bin}/cb version")
  end
end
