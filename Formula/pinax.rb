class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.3/pinax-cli-0.4.3.zip"
  version "0.4.3"
  sha256 "091934cb69fa058d1a6f1ae23bee324245dd5380b5aab4611b9bbc4c43694272"

  depends_on macos: :sonoma

  def install
    bin.install "bin/pinax"
    # The encoders pinax runs, found at ../libexec/pinax from the binary.
    # They stay out of bin so they don't shadow other installs of them.
    (libexec/"pinax").install Dir["libexec/pinax/*"]
    pkgshare.install "share/pinax/licenses"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
