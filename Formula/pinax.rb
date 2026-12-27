class Pinax < Formula
  desc "Self-hosted image catalog (command-line tool)"
  homepage "https://github.com/gitkeniwo/pinax"
  url "https://github.com/gitkeniwo/pinax/releases/download/v0.4.11/pinax-cli-0.4.11.zip"
  version "0.4.11"
  sha256 "8d72b3e6606e192beb96fe29ea6db1ef52b2e713da098807cd34b63f45d26e51"

  depends_on macos: :sonoma

  def install
    bin.install "bin/pinax"
    # The encoders pinax runs, found at ../libexec/pinax from the binary.
    # They stay out of bin so they don't shadow other installs of them.
    (libexec/"pinax").install Dir["libexec/pinax/*"]
    pkgshare.install "share/pinax/licenses"
  end

  def post_install
    app_path = [
      Pathname("/Applications/Pinax.app"),
      Pathname("#{Dir.home}/Applications/Pinax.app"),
    ].find(&:exist?)

    if app_path.nil?
      opoo <<~EOS
        Pinax.app is not installed. To install the matching desktop app:
          brew install --cask gitkeniwo/pinax/pinax
      EOS
      return
    end

    plist = app_path/"Contents/Info.plist"
    app_ver = if plist.exist?
      begin
        out = Utils.popen_read("/usr/libexec/PlistBuddy", "-c", "Print :CFBundleShortVersionString", plist.to_s).strip
        $?.success? ? out : nil
      rescue StandardError
        nil
      end
    end

    if app_ver.nil? || app_ver.empty?
      opoo <<~EOS
        Found Pinax.app at #{app_path}, but could not read its version.
        pinax CLI #{version} expects a matching desktop app:
          brew upgrade --cask gitkeniwo/pinax/pinax
      EOS
    elsif app_ver != version.to_s
      opoo <<~EOS
        Pinax.app version #{app_ver} does not match pinax CLI #{version}.
        To upgrade:
          brew upgrade --cask gitkeniwo/pinax/pinax
      EOS
    end
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/pinax --help")
  end
end
