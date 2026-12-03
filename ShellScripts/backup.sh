#!/bin/bash

# Backup Automation Script

SOURCE="$HOME/Documents"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Generate timestamp
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup archive
tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" \
    -C "$HOME" Documents

echo "================================"
echo "       BACKUP COMPLETED"
echo "================================"
echo "Source: $SOURCE"
echo "Backup Location: $BACKUP_DIR"
echo "Backup File: backup_$DATE.tar.gz"
echo "================================"