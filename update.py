"""Generate the Homebrew formula from a published Supergif release."""
import hashlib
import re
import sys
from pathlib import Path
from urllib.request import urlopen

if len(sys.argv) != 2 or not re.fullmatch(r'v\d+\.\d+\.\d+', sys.argv[1]):
    raise SystemExit('Usage: python3 update.py vX.Y.Z')
tag = sys.argv[1]
root = f'https://github.com/jordanful/supergif/releases/download/{tag}/'
with urlopen(root + 'SHA256SUMS', timeout=30) as response:
    checks = {name: sha for sha, name in (line.split() for line in response.read().decode().splitlines())}

formula = f'''class Supergif < Formula
  desc "GIF89a encoder for short videos"
  homepage "https://github.com/jordanful/supergif"
  version "{tag[1:]}"
'''
for os, target in [('macos', 'apple-darwin'), ('linux', 'unknown-linux-musl')]:
    formula += f'\n  on_{os} do\n'
    for cpu, arch in [('arm', 'aarch64'), ('intel', 'x86_64')]:
        name = f'supergif-{tag}-{arch}-{target}.tar.gz'
        with urlopen(root + name, timeout=60) as response:
            digest = hashlib.sha256(response.read()).hexdigest()
        if checks[name] != digest:
            raise SystemExit(f'Checksum mismatch for {name}')
        formula += f'''    on_{cpu} do
      url "{root}{name}"
      sha256 "{digest}"
    end
'''
    formula += '  end\n'
formula += '''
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
'''
Path('Formula/supergif.rb').write_text(formula)
