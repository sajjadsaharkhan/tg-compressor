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

## Install

Download the latest build from the [Releases page](https://github.com/sajjadsaharkhan/tg-compressor/releases). Nothing else to install: ffmpeg comes with it.

- **macOS** (Apple Silicon): open `TG-Compress-*-macos-arm64.dmg` and drag **TG Compress** onto **Applications**.
  The app isn't notarized, so the first time macOS blocks it: open **System Settings → Privacy & Security** and click **Open Anyway**.
- **Windows**: run `TG-Compress-Setup-*-x64.exe` (no admin needed). It adds a Start menu shortcut.
  SmartScreen may warn about an unknown publisher: click **More info → Run anyway**.
- **Linux** (Debian/Ubuntu): `sudo apt install ./tg-compress_*.deb` (installs ffmpeg as a dependency).

The script and source builds need [ffmpeg](https://ffmpeg.org) on your `PATH` (`brew install ffmpeg`, `sudo apt install ffmpeg`, `winget install ffmpeg`).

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

## License note

Release builds bundle a GPL build of [FFmpeg](https://ffmpeg.org) (with x264): [BtbN/FFmpeg-Builds](https://github.com/BtbN/FFmpeg-Builds) on Windows, [martin-riedl.de](https://ffmpeg.martin-riedl.de) on macOS.
