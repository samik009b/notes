#!/bin/bash

SOURCE="/media/samikb/dev/obsidian/100 College"
DESTINATION="/media/samikb/dev/notes"

if [ ! -d "$SOURCE" ]; then
    echo "Source folder does not exist!"
    exit 1
fi

mkdir -p "$DESTINATION" || exit 1

echo "Starting backup..."

if rsync -avh --progress "$SOURCE/" "$DESTINATION/"; then
    echo "Backup completed: $(date)"
else
    echo "Backup failed!"
    exit 1
fi
