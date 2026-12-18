class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.6/pinax-cli-0.4.6.zip"
  version "0.4.6"
  sha256 "d1f4a0e6823dc6aaf024ba5f59ad31aca079c6daabf2e0ee4e749b2280efdd00"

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
