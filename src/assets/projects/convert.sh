#!/usr/bin/env bash

# Exit on error
set -e

# Loop through all mp4 files
for file in *.mp4; do
  # Skip if no files match
  [ -e "$file" ] || continue

  # Get filename without extension
  filename="${file%.mp4}"

  echo "Converting: $file -> $filename.webm"

  ffmpeg -i "$file" "$filename.webm"
done

echo "Done!"
