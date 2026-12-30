class Supergif < Formula
  desc "GIF89a encoder for short videos"
  homepage "https://github.com/jordanful/supergif"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.3/supergif-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "db6c5c0f25e12f02115760c2fa1750b032f43c128963be324b5f551d7edc5325"
    end
    on_intel do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.3/supergif-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "a01d9792c15cb2ef4cdce4dc3aedf9b7e6a6888042d171a9eed49dda6898eeca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.3/supergif-v0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a61c9e1ae795bb163028cfcd134f5310c9c0bc60cf7f23aa367c5f9c9b298c91"
    end
    on_intel do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.3/supergif-v0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eed87f1780c80fe39395c5cfe0eef6590ec998057858f3053d86c1c0f2edb2c7"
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
