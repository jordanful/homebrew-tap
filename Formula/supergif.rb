class Supergif < Formula
  desc "GIF89a encoder for short videos"
  homepage "https://github.com/jordanful/supergif"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.0/supergif-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "011e083e642fe69b26a87ef6e5071745afc3c677d36b98aedd489aed9c9e1def"
    end
    on_intel do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.0/supergif-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f8b67ea4e110bc380ee29a47b1202fb1d8a18c388f206167f500c963d56911b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.0/supergif-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d52fe32245c6046bd8b3febbb0cf9d404a482c19aacd196f85b2ecf9b0a3d55c"
    end
    on_intel do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.0/supergif-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "144079b1839a105d5c178fa337528b62c5ce5b674d9fb20a4a099c15937d703f"
    end
  end

  depends_on "ffmpeg"
  depends_on "python"

  def install
    libexec.install "supergif", "supergif-encoder"
    bin.install_symlink libexec/"supergif"
  end

  test do
    assert_equal "supergif #{version}", shell_output("#{bin}/supergif --version").strip
    system "ffmpeg", "-v", "error", "-f", "lavfi", "-i", "testsrc=size=64x64:rate=20",
           "-frames:v", "4", "-c:v", "ffv1", "test.mkv"
    system bin/"supergif", "--fps", "20", "test.mkv", "test.gif"
    assert_equal "GIF89a", File.binread("test.gif", 6)
  end
end
