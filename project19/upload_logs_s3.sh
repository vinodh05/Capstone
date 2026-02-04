#!/bin/bash

set -euo pipefail



LOGFILE="/var/log/myapp/app.log"

BUCKET="vin-project2-s3-bucket"

PREFIX="backups/logs"

HOSTNAME=$(hostname)



DATE=$(date +"%Y/%m/%d")

TS=$(date +"%H%M%S")



# skip if file missing or empty

if [ ! -s "$LOGFILE" ]; then

  exit 0

fi



S3_KEY="$PREFIX/$HOSTNAME/$DATE/app-$TS.log"



aws s3 cp "$LOGFILE" "s3://$BUCKET/$S3_KEY"



# optional: clear after upload (so you don’t re-upload same lines)

truncate -s 0 "$LOGFILE"

