#!/bin/bash

# Linux Backup Guardian - Automated Backup System

PROJECT_DIR="$HOME/linux-backup-guardian"
SOURCE_DIR="$PROJECT_DIR/source"
BACKUP_DIR="$PROJECT_DIR/backups"
LOG_DIR="$PROJECT_DIR/logs"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="backup_$TIMESTAMP.tar.gz"
LOG_FILE="$LOG_DIR/backup.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

if [ ! -d "$SOURCE_DIR" ]; then
    log_message "ERROR: Source directory not found."
    exit 1
fi

if tar -czf "$BACKUP_DIR/$BACKUP_FILE" -C "$PROJECT_DIR" source; then

    if (cd "$BACKUP_DIR" && sha256sum "$BACKUP_FILE" > "$BACKUP_FILE.sha256"); then
        log_message "SUCCESS: Backup created: $BACKUP_FILE"
        log_message "SUCCESS: SHA256 checksum generated."
    else
        log_message "ERROR: Checksum generation failed."
        exit 1
    fi

else
    log_message "ERROR: Backup creation failed."
    exit 1
fi
