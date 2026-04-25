#!/bin/bash

INPUT_DIR="."
OUTPUT_DIR="audio"

mkdir -p "$OUTPUT_DIR"

for i in $(seq -w 1 52); do
    FILE=$(ls "$INPUT_DIR"/*"Idaten Jump - $i"*".mkv" 2>/dev/null)

    if [ -z "$FILE" ]; then
        echo "Episode $i not found, skipping..."
        continue
    fi

    OUTPUT="$OUTPUT_DIR/episode_$i.wav"

    echo "Processing: $FILE"

    ffmpeg -y -i "$FILE" \
        -vn \
        -ac 1 \
        -ar 16000 \
        -c:a pcm_s16le \
        "$OUTPUT"

    echo "Saved: $OUTPUT"

done

echo "All done."
