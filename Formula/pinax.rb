class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.4/pinax-cli-0.4.4.zip"
  version "0.4.4"
  sha256 "3fa744645ce2abafce926e9b9d553848acb9332d54046938d0904395dc144101"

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
