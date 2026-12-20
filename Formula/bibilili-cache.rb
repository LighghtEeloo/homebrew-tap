class BibililiCache < Formula
  desc "Local cache companion service for the Bibilili browser extension"
  homepage "https://github.com/LighghtEeloo/bibilili"
  version "0.1.0"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.0/bibilili-cache-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2d2ab7d074314b1bef4ef5ef70afdcb194524fa21cc942d15a95b3dd513217a8"
    end
    on_intel do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.0/bibilili-cache-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ae64d9e1dea44c8289854202e2f0ab63177b22ea0aeacb91148bd0e105789a61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.0/bibilili-cache-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47553dfc2d1f04738bc7576a2338b7edcfc48711b0f453197c83530cdce8f1b8"
    end
    on_intel do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.0/bibilili-cache-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b1032078fa5f141363e7bcc3d0d8ef550252f1d2b3c446052fd03ccd7cd038c"
    end
  end

  def install
    bin.install "bibilili-cache"
  end

  service do
    run [opt_bin/"bibilili-cache", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/bibilili-cache.log"
    error_log_path var/"log/bibilili-cache.err.log"
  end

  def caveats
    <<~EOS
      To start bibilili-cache now and restart at login:
        brew services start bibilili-cache

      To print the pairing token for the Bibilili browser extension:
        bibilili-cache token
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bibilili-cache --help")
  end
end
