class BibililiCache < Formula
  desc "Local cache companion service for the Bibilili browser extension"
  homepage "https://github.com/LighghtEeloo/bibilili"
  version "0.1.2"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.2/bibilili-cache-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "7c53aa3477e92207fa2aff67873822c2340617a6acd285e8356e30f173717479"
    end
    on_intel do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.2/bibilili-cache-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "7c9a12b8c202c393b9c4272290a3ed97282d9d0c9fa19e473c555c2456ea634e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.2/bibilili-cache-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbf80f884166918338fca91f06dd6959d86f5e92c253ad6882da937d9a39831e"
    end
    on_intel do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.2/bibilili-cache-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b17bf3d6e3628406a697a6e27500d2246bcac1dd6b73d70562d847ee05ee5f3"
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
