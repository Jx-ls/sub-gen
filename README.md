# Anime Subtitle Generator

Automatically extract audio from anime episodes and generate English subtitles using Whisper. This project consists of two Bash scripts:

1. **Audio Extraction** – Converts `.mkv` episodes into 16 kHz mono WAV files.
2. **Subtitle Generation** – Uses `faster-whisper` to translate Japanese speech directly into English `.srt` subtitle files.

## Features

* Batch processes all episodes automatically
* Extracts high-quality mono audio optimized for speech recognition
* Generates English subtitles directly from Japanese audio
* Voice Activity Detection (VAD) for improved transcription quality
* Parallel subtitle generation for faster processing
* Automatically skips already processed files
* Produces standard `.srt` subtitle files compatible with most media players

## Project Structure

```text
.
├── extract_audio.sh
├── generate_subtitles.sh
├── audio/
│   ├── episode_01.wav
│   ├── episode_02.wav
│   └── ...
├── subs/
│   ├── episode_01.srt
│   ├── episode_02.srt
│   └── ...
└── README.md
```

## Tech Stack

### Languages

* Bash
* Python 3

### Libraries

* faster-whisper
* CTranslate2

### Tools

* FFmpeg
* Whisper Medium Model
* Voice Activity Detection (VAD)

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/Jx-ls/sub-gen.git
cd sub-gen
```

### 2. Install FFmpeg

Ubuntu/Debian

```bash
sudo apt update
sudo apt install ffmpeg
```

Verify installation:

```bash
ffmpeg -version
```

### 3. Install Python dependencies

```bash
python3 -m venv venv
source venv/bin/activate
```

Install Faster Whisper:

```bash
pip install faster-whisper
```

The Whisper model will be downloaded automatically on the first run.

## Usage

### Step 1: Place Episodes

Copy all `.mkv` files into the project directory.

Example:

```text
Idaten Jump - 01.mkv
Idaten Jump - 02.mkv
...
Idaten Jump - 52.mkv
```

The scripts search for files matching:

```text
*Idaten Jump - XX*.mkv
```

where `XX` is the episode number.

### Step 2: Extract Audio

```bash
chmod +x extract_audio.sh
./extract_audio.sh
```

This creates:

```text
audio/
    episode_01.wav
    episode_02.wav
    ...
```

Audio format:

* 16 kHz
* Mono
* PCM 16-bit WAV

which is optimal for Whisper.

### Step 3: Generate Subtitles

```bash
chmod +x generate_subtitles.sh
./generate_subtitles.sh
```

Generated subtitles are saved in:

```text
subs/
    episode_01.srt
    episode_02.srt
    ...
```

## Configuration

### Change Whisper Model

Replace:

```python
WhisperModel("medium", compute_type="int8")
```

with, for example:

```python
WhisperModel("small", compute_type="int8")
```

or

```python
WhisperModel("large-v3", compute_type="float16")
```

depending on available hardware and desired accuracy.

### Parallel Workers

Modify:

```bash
MAX_JOBS=4
```

Increase this value if your CPU has more cores.

## Output

Example:

```text
audio/
├── episode_01.wav
├── episode_02.wav
└── ...

subs/
├── episode_01.srt
├── episode_02.srt
└── ...
```

## Notes

* Existing subtitle files are skipped automatically.
* Missing episodes are ignored without stopping the pipeline.
* Whisper model files are downloaded only once and cached for future runs.
* Larger Whisper models provide better translation quality but require more computation.
