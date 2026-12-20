#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="/var/backups/sample-client-app"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
DB_CONTAINER="postgres_db"
DB_NAME="${POSTGRES_DB:-appdb}"
DB_USER="${POSTGRES_USER:-appuser}"

mkdir -p "${BACKUP_DIR}"

echo "=== Starting Database Backup: ${TIMESTAMP} ==="

if docker ps | grep -q "${DB_CONTAINER}"; then
    BACKUP_FILE="${BACKUP_DIR}/db_backup_${DB_NAME}_${TIMESTAMP}.sql.gz"
    echo "Backing up PostgreSQL database '${DB_NAME}'..."
    docker exec "${DB_CONTAINER}" pg_dump -U "${DB_USER}" "${DB_NAME}" | gzip > "${BACKUP_FILE}"
    echo "✅ Database backup created: ${BACKUP_FILE}"
else
    echo "⚠️ Warning: Database container ${DB_CONTAINER} not running. Skipping DB dump."
fi

echo "Cleaning up backups older than 14 days..."
find "${BACKUP_DIR}" -type f -name "*.sql.gz" -mtime +14 -exec rm -f {} \;

echo "=== Backup Process Completed Successfully ==="

# Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release)
