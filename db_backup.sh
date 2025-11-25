#!/bin/bash

# Database details
DATABASE_NAME="webdata"
DATABASE_USER="webuser"
DATABASE_PASSWORD="Password@123"

# Backup location
BACKUP_DIR="/var/backups/webdata"

# Create backup directory if it does not exist
mkdir -p "$BACKUP_DIR"

# Current date and time for unique file name
CURRENT_TIME=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup file full path
BACKUP_FILE="${BACKUP_DIR}/${DATABASE_NAME}_backup_${CURRENT_TIME}.sql"

# Take backup using mysqldump
mysqldump --no-tablespaces -u "$DATABASE_USER" -p"$DATABASE_PASSWORD" "$DATABASE_NAME" > "$BACKUP_FILE"

# Delete backup files older than 7 days
find "$BACKUP_DIR" -type f -name "*.sql" -mtime +7 -delete
