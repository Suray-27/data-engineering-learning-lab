#!/usr/bin/env bash

set -euo pipefail

log() {
   echo "[$(date +"%Y-%m-%d %H:%M:%S")] $*"
}

if [[ $# -lt 2 ]]; then
   echo "Usage: $0 <source_dir> <backup_dir> [retention_days]" >&2
   exit 1
fi

SOURCE_DIR="$1"
RETENTION_DAYS="${3:-7}"
BACKUP_DIR="$2"
TIMESTAMP="$(date +"%Y%m%d_%H%M%S")"
ARCHIVE_PATH="${BACKUP_DIR}/backup_${TIMESTAMP}.tar.gz"

if [[ ! -d "$SOURCE_DIR" ]]; then
   echo "ERROR: Source directory '$SOURCE_DIR' does not exist." >&2
   exit 1
fi

log "Starting backup of '$SOURCE_DIR'..."
mkdir -p "$BACKUP_DIR"
tar -czf "$ARCHIVE_PATH" -C "$SOURCE_DIR" .

BACKUP_SIZE="$(du -h "$ARCHIVE_PATH" | cut -f1)"
log "Backup created: '$ARCHIVE_PATH' (size: $BACKUP_SIZE)"

find "$BACKUP_DIR" -type f -iname "*.tar.gz" -mtime +"$RETENTION_DAYS" -delete
log "Retention cleanup complete (>${RETENTION_DAYS} days)"

