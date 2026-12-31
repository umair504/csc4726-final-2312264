#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh <team>"
    exit 1
fi

TEAM="$1"
SOURCE="/srv/$TEAM"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Team folder $SOURCE does not exist."
    exit 1
fi

DATE=$(date +%Y-%m-%d)
BACKUP="/srv/backups/${TEAM}_${DATE}.tar.gz"

tar -czf "$BACKUP" -C /srv "$TEAM"

echo "Backup created successfully: $BACKUP"
