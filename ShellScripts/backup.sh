#!/bin/bash
# Author: Anshul Jain (Roll No: 2601410019)
# Description: Creates a timestamped .tar.gz archive of a target folder and logs the result.

if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder_path>"
    exit 1
fi

TARGET_DIR="$1"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory '$TARGET_DIR' does not exist."
    exit 1
fi

BACKUP_ROOT="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_ROOT"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_FILE="$BACKUP_ROOT/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_ROOT/backup.log"

tar -czf "$ARCHIVE_FILE" -C "$(dirname "$TARGET_DIR")" "$(basename "$TARGET_DIR")"
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
    SIZE=$(du -h "$ARCHIVE_FILE" | cut -f1)
    echo "Success: Backup created at $ARCHIVE_FILE ($SIZE)"
    echo "[$TIMESTAMP] SUCCESS: '$TARGET_DIR' -> '$ARCHIVE_FILE' ($SIZE)" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup for '$TARGET_DIR'."
    echo "[$TIMESTAMP] FAILED: Could not back up '$TARGET_DIR'" >> "$LOG_FILE"
    exit 1
fi
