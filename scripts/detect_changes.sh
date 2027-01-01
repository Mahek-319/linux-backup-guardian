#!/bin/bash

# Linux Backup Guardian - File Change Detection

PROJECT_DIR="$HOME/linux-backup-guardian"
SOURCE_FILE="$PROJECT_DIR/source/important.conf"
CHECKSUM_FILE="$PROJECT_DIR/config/source_checksum.sha256"

if [ ! -f "$SOURCE_FILE" ] || [ ! -f "$CHECKSUM_FILE" ]; then
    echo "ERROR: Source or checksum file not found!"
    exit 1
fi

if sha256sum -c "$CHECKSUM_FILE" > /dev/null 2>&1; then
    echo "NO CHANGE: Source file is unchanged."
else
    echo "CHANGE DETECTED: Source file has been modified!"
fi
