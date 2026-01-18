#!/bin/bash
DB_USER=$1
DB_PASS=$2
DB_NAME=$3

echo "$DB_USER, $DB_PASS, $DB_NAME"

PGPASSWORD="$DB_PASS" psql -h localhost -p 5432 -U "$DB_USER" -d "$DB_NAME" -c "SELECT 1" > /dev/null 2>&1

if [ $? -eq 0 ]; then
  echo "Connection successful!"
else
  echo "Connection failed."
fi   
