#!/bin/bash

cd backups || exit

echo "Available backups:"
git log --oneline

echo ""
echo "Enter commit ID to restore:"
read commit

if git checkout $commit -- .; then
    echo "Restored files from commit $commit"
else
    echo "Invalid commit ID!"
    exit 1
fi

echo "Extracting backup..."

LATEST=$(ls -t | head -n 1)

cd "$LATEST" || exit

for file in *.tar.gz
do
    tar -xzf "$file" -C /
done

echo "Restore completed!"
