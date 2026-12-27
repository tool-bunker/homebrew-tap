class CodeBuster < Formula
  desc "Repository analysis for developers and AI coding agents"
  homepage "https://github.com/tool-bunker/code-buster"
  license "MIT"

  if OS.mac?
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.2.1/code-buster-macos-arm64.tar.gz"
    sha256 "f9b467c5c0cfc1112805dbf73f7fe5b101126e88adaf47622c82e899f5ccdb80"
  else
    url "https://github.com/tool-bunker/code-buster/releases/download/v1.2.1/code-buster-linux-x64.tar.gz"
    sha256 "079687ade27ca31a4635d68990bc452551bb9638225886d6cee320fc3a0750df"
  end

  depends_on arch: :arm64 if OS.mac?
  depends_on arch: :x86_64 if OS.linux?

  def install
    bin.install "cb"
  end

  test do
    assert_match "cb 1.2.1", shell_output("#{bin}/cb version")
  end
end
