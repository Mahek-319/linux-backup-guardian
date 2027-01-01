#!/bin/bash

# Linux Backup Guardian - Backup Retention Policy

PROJECT_DIR="$HOME/linux-backup-guardian"
BACKUP_DIR="$PROJECT_DIR/backups"
MAX_BACKUPS=5

BACKUP_COUNT=$(find "$BACKUP_DIR" -maxdepth 1 -type f -name 'backup_*.tar.gz' | wc -l)

while [ "$BACKUP_COUNT" -gt "$MAX_BACKUPS" ]; do

    OLDEST_BACKUP=$(find "$BACKUP_DIR" -maxdepth 1 -type f -name 'backup_*.tar.gz' | sort | head -n 1)

    if [ -z "$OLDEST_BACKUP" ]; then
        break
    fi

    rm -f -- "$OLDEST_BACKUP" "$OLDEST_BACKUP.sha256"

    echo "Deleted old backup: $(basename "$OLDEST_BACKUP")"

    BACKUP_COUNT=$((BACKUP_COUNT - 1))
done

echo "Backup retention check completed."
echo "Current backups: $BACKUP_COUNT"
