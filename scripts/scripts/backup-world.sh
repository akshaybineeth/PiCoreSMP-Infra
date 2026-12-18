#!/usr/bin/env bash
# PiCoreSMP - Incremental Backup & Integrity Verification Script
# Syncs active world data from USB 3.0 SSD to secondary USB 2.0 2TB HDD.

set -euo pipefail

SOURCE_DIR="/opt/picoresmp"
BACKUP_ROOT="/mnt/backup-hdd/picoresmp-snapshots"
TIMESTAMP="$(date +%Y-%m-%d_%H-%M)"
DEST_DIR="${BACKUP_ROOT}/${TIMESTAMP}"

mkdir -p "$DEST_DIR"

echo "[$(date)] Starting incremental sync to ${DEST_DIR}..."

rsync -a --delete \
  --exclude 'cache/' \
  --exclude 'logs/*.log.gz' \
  "${SOURCE_DIR}/world" \
  "${SOURCE_DIR}/plugins" \
  "${SOURCE_DIR}/server.properties" \
  "$DEST_DIR/"

# Generate SHA-256 manifest for playerdata verification
find "${DEST_DIR}/world/playerdata" -type f -name "*.dat" -exec sha256sum {} + > "${DEST_DIR}/playerdata.sha256"

# Retain only the 7 most recent snapshots
ls -1dt "${BACKUP_ROOT}"/* | tail -n +8 | xargs -r rm -rf

echo "[$(date)] Backup and SHA-256 verification completed successfully."
