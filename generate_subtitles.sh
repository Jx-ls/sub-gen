#!/bin/bash

AUDIO_DIR="audio"
SUBS_DIR="subs"
MAX_JOBS=4

mkdir -p "$SUBS_DIR"

process_file () {
    file="$1"

    filename=$(basename "$file")
    episode="${filename%.*}"
    output="$SUBS_DIR/${episode}.srt"

    if [ -f "$output" ]; then
        echo "Skipping $episode"
        return
    fi

    echo "Processing $episode"

python3 - <<EOF "$file" "$output"
from faster_whisper import WhisperModel
import sys

audio_file = sys.argv[1]
output_file = sys.argv[2]

model = WhisperModel("medium", compute_type="int8")

segments, info = model.transcribe(
    audio_file,
    language="ja",
    task="translate",
    vad_filter=True
)

def fmt(t):
    h = int(t // 3600)
    m = int((t % 3600) // 60)
    s = int(t % 60)
    ms = int((t - int(t)) * 1000)
    return f"{h:02}:{m:02}:{s:02},{ms:03}"

with open(output_file, "w", encoding="utf-8") as f:
    for i, seg in enumerate(segments, 1):
        f.write(f"{i}\n")
        f.write(f"{fmt(seg.start)} --> {fmt(seg.end)}\n")
        f.write(seg.text.strip() + "\n\n")
EOF

    echo "Done $episode"
}

job_count=0

for file in "$AUDIO_DIR"/episode_*.wav; do
    [ -e "$file" ] || continue

    process_file "$file" &

    ((job_count++))

    if (( job_count >= MAX_JOBS )); then
        wait -n
        ((job_count--))
    fi
done

wait

echo "All subtitles generated."
