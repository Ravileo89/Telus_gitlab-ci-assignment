#!/bin/bash

MEM=$(free | awk '/Mem:/ {print $3*100/$2}' | cut -d'.' -f1)

if [ "$MEM" -gt 80 ]; then
    echo "High Memory usage: $MEM%"
else
    echo "Memory usage normal: $MEM%"
fi
