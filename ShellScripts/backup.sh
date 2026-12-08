
#!/bin/bash

# Author: Ansh Rathore
# Purpose: Create a timestamped backup of a directory

echo "=================================="
echo "       AUTOMATIC BACKUP"
echo "=================================="

read -p "Enter the folder path to backup: " SOURCE

if [ ! -d "$SOURCE" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FOLDER_NAME=$(basename "$SOURCE")
BACKUP_FILE="$BACKUP_DIR/${FOLDER_NAME}_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup location: $BACKUP_FILE"
else
    echo "Backup failed."
    exit 1
fi

echo "=================================="
