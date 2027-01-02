class PinaxSync < Formula
  desc "Syncs a Pinax library with Pinax on the iPhone"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.12/pinax-sync-0.4.12.zip"
  version "0.4.12"
  sha256 "2982a8eb83a36b11b3d7ab7bbb7912f848b2f3f65621a8579ad3c2fdede73275"

  depends_on macos: :sequoia

  def install
    bin.install "pinax-sync"
  end

  def caveats
    <<~EOS
      To set up syncing, pair an iPhone and sync every minute:
        pinax-sync setup
        pinax-sync pair
        pinax-sync install
    EOS
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax-sync --help")
  end
end
