class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.2/pinax-cli-0.4.2.zip"
  version "0.4.2"
  sha256 "59395614ad7ef0bae0bce41835446278308de9cfc23e076329b0c8cb72cdf6e7"

  depends_on macos: :sonoma

  def install
    bin.install "pinax"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
