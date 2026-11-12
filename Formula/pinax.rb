class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/homebrew-pinax"
  url "https://github.com/gitkeniwo/homebrew-pinax/releases/download/v0.3.3/pinax-cli-0.3.3.zip"
  version "0.3.3"
  sha256 "af9d0d35d700abf03829d2926fe35098fe3f8c34903307a216af0a29828725c2"

  depends_on macos: :sonoma

  def install
    bin.install "pinax"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
