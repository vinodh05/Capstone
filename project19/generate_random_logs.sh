#!/bin/bash

LOGFILE="/var/log/myapp/app.log"

HOSTNAME=$(hostname)



LEVELS=("INFO" "WARN" "ERROR" "DEBUG")

SERVICES=("auth" "payment" "orders" "inventory" "api")

MESSAGES=("Request processed" "DB connection ok" "Timeout from upstream" "Invalid token" "Cache miss" "Retrying request" "Disk usage high" "User login success")



# generate 5-20 log lines

COUNT=$((RANDOM % 16 + 5))



for i in $(seq 1 $COUNT); do

  TS=$(date +"%Y-%m-%d %H:%M:%S")

  LEVEL=${LEVELS[$RANDOM % ${#LEVELS[@]}]}

  SERVICE=${SERVICES[$RANDOM % ${#SERVICES[@]}]}

  MSG=${MESSAGES[$RANDOM % ${#MESSAGES[@]}]}

  IP="$((RANDOM%255)).$((RANDOM%255)).$((RANDOM%255)).$((RANDOM%255))"

  LATENCY="$((RANDOM % 900 + 10))ms"

  STATUS=$(( (RANDOM % 10) > 1 ? 200 : 500 ))



  echo "$TS [$LEVEL] host=$HOSTNAME service=$SERVICE status=$STATUS latency=$LATENCY ip=$IP msg=\"$MSG\"" >> "$LOGFILE"

done

