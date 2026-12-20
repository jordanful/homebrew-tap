# Supergif for Homebrew

Install [Supergif](https://github.com/jordanful/supergif) on macOS or Linux, on ARM64 or x86-64.

```sh
brew install jordanful/tap/supergif
supergif --fps 20 --width 640 input.mp4 output.gif
```

Homebrew installs Python and FFmpeg along with the prebuilt encoder.

To update, run `brew update && brew upgrade supergif`.

## Maintainers

After a stable GitHub release, run `python3 update.py v0.1.0` with the new tag. Check the generated formula and commit the change.
