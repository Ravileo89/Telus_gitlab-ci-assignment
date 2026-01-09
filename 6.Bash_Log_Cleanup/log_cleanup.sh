#!/bin/bash

LOG_DIR="/var/log/ravi"
THRESHOLD=100   # size in MB

for file in $LOG_DIR/*.log
do
    SIZE=$(du -m "$file" | awk '{print $1}')

    if [ "$SIZE" -ge "$THRESHOLD" ]
    then
        echo "Cleaning $file (size: ${SIZE}MB)"
        > "
