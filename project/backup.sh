#!/bin/bash

echo "Starting backup..."

BACKUP_DIR="./backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

while read line
do
    if [ -d "$line" ]; then
        
        if grep -Fxq "$line" .backupignore; then
            echo "Skipping ignored path: $line"
            continue
        fi

        mkdir -p "$BACKUP_DIR/$DATE"
        tar -czf "$BACKUP_DIR/$DATE/$(basename $line).tar.gz" "$line"

        echo "Backed up: $line"
    else
        echo "Invalid path: $line"
    fi

done < config.txt

cd "$BACKUP_DIR"

git add .
git commit -m "Backup on $DATE"

echo "Backup completed!"
