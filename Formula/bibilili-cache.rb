class BibililiCache < Formula
  desc "Local cache companion service for the Bibilili browser extension"
  homepage "https://github.com/LighghtEeloo/bibilili"
  version "0.1.1"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.1/bibilili-cache-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "a41e01cb98aadf9f311c3aaf6f72df4a2b5f727d6f0bbe4855a53f4289892669"
    end
    on_intel do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.1/bibilili-cache-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "51209d4901aac25d43b66a860e28c229a786f1c55872abb4bd68e1f4b429a388"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.1/bibilili-cache-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fef7210dc45c8af6da340bc979f39204ad470f91b3e2382088ec4999b9b61df5"
    end
    on_intel do
      url "https://github.com/LighghtEeloo/bibilili/releases/download/cache-v0.1.1/bibilili-cache-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ef34150582c9c6cf99f14c5e0ec87f0e969915b685a6f3af8239873cce6eef4f"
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
