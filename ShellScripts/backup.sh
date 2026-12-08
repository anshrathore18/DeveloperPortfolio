
#!/bin/bash

# Author: Ansh Rathore
# Purpose: Create a timestamped folder backup

if [ $# -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FOLDER_NAME=$(basename "$SOURCE")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup successful!"
    echo "Filename: $(basename "$BACKUP_FILE")"
    echo "Size: $SIZE"
    echo "$(date): SUCCESS - $(basename "$BACKUP_FILE"), Size: $SIZE" >> "$LOG_FILE"
else
    echo "Backup failed."
    echo "$(date): FAILED - $SOURCE" >> "$LOG_FILE"
    exit 1
fi
