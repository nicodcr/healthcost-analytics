#!/bin/bash
# Baja el dump de S3 y lo restaura en RDS. Se corre en la EC2 desde la carpeta del repo:
#   bash aws/cargar_rds.sh
set -e
source .env

aws s3 cp "s3://$S3_BUCKET/dump/synthea.dump" dataset/synthea.dump

export PGPASSWORD=$POSTGRES_PASSWORD PGSSLMODE=require
pg_restore -h "$DB_HOST" -U "$POSTGRES_USER" -d "$POSTGRES_DB" \
  --no-owner --no-privileges --clean --if-exists dataset/synthea.dump

psql -h "$DB_HOST" -U "$POSTGRES_USER" -d "$POSTGRES_DB" \
  -c "select count(*) as encuentros from analytics.fact_encounters"
