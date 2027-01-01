#!/bin/bash

# Linux Backup Guardian - Failure Alert System

PROJECT_DIR="$HOME/linux-backup-guardian"
LOG_FILE="$PROJECT_DIR/logs/backup.log"

alert_failure() {
    MESSAGE="$1"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ALERT: $MESSAGE" | tee -a "$LOG_FILE"
}

alert_failure "Backup operation failed!"
