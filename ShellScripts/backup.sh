#!/bin/bash
# Author: YOUR_NAME (Roll No: YOUR_ROLL_NO)
# Script: backup.sh - creates a timestamped .tar.gz backup of a folder

# 1. Check that an argument was provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Check that the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

mkdir -p "$BACKUP_DIR"

# 3. Create the compressed archive
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)
    echo "Backup successful!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"
    echo "$(date '+%Y-%m-%d %H:%M:%S') SUCCESS $FILENAME ($SIZE) source=$SOURCE" >> "$LOG_FILE"
else
    echo "Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAILED source=$SOURCE" >> "$LOG_FILE"
    exit 1
fi
