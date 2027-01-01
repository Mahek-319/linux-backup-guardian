#!/bin/bash

# Linux Backup Guardian - Automatic Backup on File Change

PROJECT_DIR="$HOME/linux-backup-guardian"
CHECKSUM_FILE="$PROJECT_DIR/config/source_checksum.sha256"

if [ ! -f "$CHECKSUM_FILE" ]; then
    echo "ERROR: Checksum file not found!"
    "$PROJECT_DIR/scripts/alert.sh"
    exit 1
fi

if sha256sum -c "$CHECKSUM_FILE" > /dev/null 2>&1; then
    echo "NO CHANGE: Backup not required."
else
    echo "CHANGE DETECTED: Starting automatic backup..."

    if "$PROJECT_DIR/scripts/backup.sh"; then
        sha256sum "$PROJECT_DIR/source/important.conf" > "$CHECKSUM_FILE"
        echo "SUCCESS: Backup completed and baseline checksum updated."
    else
        echo "ERROR: Automatic backup failed!"
        "$PROJECT_DIR/scripts/alert.sh"
        exit 1
    fi
fi
