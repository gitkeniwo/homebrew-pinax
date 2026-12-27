class PinaxSync < Formula
  desc "Syncs a Pinax library with Pinax on the iPhone"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.11/pinax-sync-0.4.11.zip"
  version "0.4.11"
  sha256 "0efe5e7e17ace4aad89ee77af09b7bb3704ae65f9ffea2ed87501f2f37614170"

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
