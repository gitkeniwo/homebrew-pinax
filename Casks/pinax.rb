cask "pinax" do
  version "0.4.5"
  sha256 "d3b6349b70610e4ef93e2040d6802d8b80bce8cd9b0a90d9cf5c55ce040ebfd9"

  url "https://github.com/gitkeniwo/pinax/releases/download/v#{version}/Pinax-#{version}.zip"
  name "Pinax"
  desc "Self-hosted image catalog"
  homepage "https://github.com/gitkeniwo/pinax"

  depends_on macos: ">= :sonoma"

  app "Pinax.app"

  caveats <<~EOS
    Pinax is not notarized: it has no Apple Developer ID. macOS blocks the
    first open of every new version. To open it:

      1. Open Pinax once and dismiss the warning.
      2. Open System Settings › Privacy & Security.
      3. Click "Open Anyway" next to the Pinax message, then confirm.

    The first time Pinax reads a backend credential, Keychain asks for
    access; click "Always Allow". Updates keep that answer.
  EOS
end
