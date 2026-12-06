class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.1/pinax-cli-0.4.1.zip"
  version "0.4.1"
  sha256 "5d79706f198e19d5194bcac3a1b017cfc178f919c53dd59e6638205f01b3f20f"

  depends_on macos: :sonoma

  def install
    bin.install "pinax"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
