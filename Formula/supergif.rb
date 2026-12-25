class Supergif < Formula
  desc "GIF89a encoder for short videos"
  homepage "https://github.com/jordanful/supergif"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.2/supergif-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "bf8989e10659efa5d998b671ec229d5a7179ea064e94b2eaa3984e59adb3a6f9"
    end
    on_intel do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.2/supergif-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "ec70489e26be595ca516eb77709880170400e8b17ccba5c785d4f89aab53abfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.2/supergif-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8724abce190f0e8b2b9a166894c310e3d7de5fa58190c2fc1c7355f7e0ea37b"
    end
    on_intel do
      url "https://github.com/jordanful/supergif/releases/download/v0.1.2/supergif-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e292099fa87d686848b9d592c5af1b7d47515675d7ad286a806ebfb97c9c3f09"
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
