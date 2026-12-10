#!/bin/bash

DESTINATION="/backup/summit"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

if tar -czf "$DESTINATION/summit_backup_$DATE.tar.gz" -C /srv summit
then
    echo "Backup completed successfully: $DATE"
else
    echo "Backup failed: $DATE"
    exit 1
fi
