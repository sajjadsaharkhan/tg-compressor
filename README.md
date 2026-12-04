# TG Compress

Compress videos into Telegram-friendly MP4s (H.264 + AAC, yuv420p, faststart), with a desktop app and a shell script.

## Features

- Drag and drop videos (mp4, mov, mkv, avi, webm, ...) and compress them in a queue
- **Quality mode**: fixed CRF, the smallest file that still looks good
- **Size mode**: two-pass encode that fits under a target size (e.g. 50 MB for the Bot API upload limit)
- Estimated output size, shown before you encode
- Resolution cap (480p / 720p / 1080p / original), encoder speed, audio bitrate
- **Mute**: drop the audio track entirely
- Never overwrites: outputs are named `<name>_tg.mp4` and numbered if taken

## Requirements

[ffmpeg](https://ffmpeg.org) must be installed and on your `PATH`:

| OS | Install |
|----|---------|
| macOS | `brew install ffmpeg` |
| Debian/Ubuntu | installed automatically by the `.deb` |
| Windows | `winget install ffmpeg` |

## Install

Download the latest build from the [Releases page](https://github.com/sajjadsaharkhan/tg-compressor/releases):

- **macOS** (Apple Silicon): unzip `TG-Compress-*-macos-arm64.zip` and move `TG Compress.app` to Applications.
  The app is not notarized, so the first time, right-click it and choose **Open**.
- **Linux**: `sudo apt install ./tg-compress_*.deb`
- **Windows**: unzip and run `tg-compress.exe`.

## Command-line script

```sh
./tg-compress.sh video.mp4                # quality mode -> video_tg.mp4
./tg-compress.sh -s 50 video.mp4          # fit under 50 MB
./tg-compress.sh -r 1080 -q 23 *.mov      # 1080p, higher quality, batch
./tg-compress.sh -a 0 video.mp4           # mute
```

Options: `-s MB`, `-q CRF`, `-r PIXELS`, `-p PRESET`, `-a KBPS` (0 = mute), `-o FILE`, `-c CONFIG`, `-h`.
Defaults live in [`tg-compress.conf`](tg-compress.conf).

## Build from source

Needs [Rust](https://rustup.rs) and ffmpeg.

```sh
cd gui
cargo run --release           # run the app
cargo test --release          # encode tests (need ffmpeg)
bash macos/build-app.sh       # macOS: build and install TG Compress.app to /Applications
cargo install cargo-deb && cargo deb   # Linux: build a .deb
```

## Releasing

Push a version tag and GitHub Actions builds macOS, Windows and Linux packages and attaches them to a release:

```sh
git tag v0.1.0 && git push origin v0.1.0
```
