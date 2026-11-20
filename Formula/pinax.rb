class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.3.4/pinax-cli-0.3.4.zip"
  version "0.3.4"
  sha256 "2c8975d0205012d50e08b891b8dc5a93cafb11cc92d0aab8c19dc97cf7551299"

  depends_on macos: :sonoma

  def install
    bin.install "pinax"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
