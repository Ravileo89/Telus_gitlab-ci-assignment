#!/bin/bash

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d'.' -f1)

if [ "$CPU" -gt 80 ]; then
    echo "High CPU usage: $CPU%"
else
    echo "CPU usage normal: $CPU%"
fi
