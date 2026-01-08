#!/bin/bash

# ===== CONFIGURAT=ION =====
SOURCE_DIR="/root"
BACKUP_DIR="$HOME/backups"
LOG_FILE="$HOME/backups/backup.log"
RETENTION_DAYS=7

# ===== CREATE BACKUP DIR =====
mkdir -p "$BACKUP_DIR"

# ===== =BACKUP FILE NAME =====
BACKUP_FILE="$BACKUP_DIR/backup_$(date +%F_%H-%M-%S).tar.gz"

# ===== LOG START =====
echo "[$(date)] Backup started" >> "$LOG_FILE"

# ===== CREATE BACKUP =====
if tar -czf "$BACKUP_FILE" "$SOURCE_DIR" 2>> "$LOG_FILE"; then
    echo "[$(date)] Backup successful: $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "[$(date)] Backup FAILED" >> "$LOG_FILE"
    exit 1
fi

# ===== DELETE OLD BACKUPS =====
find "$BACKUP_DIR" -name "backup_*.tar.gz" -mtime +$RETENTION_DAYS -exec rm {} \;

echo "[$(date)] Old backups cleaned (>$RETENTION_DAYS days)" >> "$LOG_FILE"
echo "Backup completed successfully"
