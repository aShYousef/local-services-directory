#!/bin/bash
BACKUP_DIR="./backups"
DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p $BACKUP_DIR

echo "💾 Creating database backups..."

docker exec local-services-postgres pg_dump -U local_services_user local_services_user_db > $BACKUP_DIR/user_db_backup_$DATE.sql
docker exec local-services-postgres pg_dump -U local_services_provider local_services_provider_db > $BACKUP_DIR/provider_db_backup_$DATE.sql

echo "✅ Backups created in $BACKUP_DIR/"
ls -la $BACKUP_DIR/*$DATE*
