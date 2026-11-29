class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.3.5/pinax-cli-0.3.5.zip"
  version "0.3.5"
  sha256 "3a806e825c3b4e66bcd1fb75a6e0162d471421d3789390b7f29fe75c4c6fd772"

  depends_on macos: :sonoma

  def install
    bin.install "pinax"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
