class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.0/pinax-cli-0.4.0.zip"
  version "0.4.0"
  sha256 "fc5e84ba9bc63c31154ebc6af983d99af9c98946df4460f0811a8e4963a83f2c"

  depends_on macos: :sonoma

  def install
    bin.install "pinax"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
