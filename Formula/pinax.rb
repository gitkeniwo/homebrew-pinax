class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.5/pinax-cli-0.4.5.zip"
  version "0.4.5"
  sha256 "fc62c65eb86a05e67c42fdeb1c40f4522fff3f7733f933431ddf623074d83a4d"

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
