#!/bin/bash

threshold=80
usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$usage" -ge "$threshold" ]; then
    echo "Disk Alert: Usage is at ${usage}%. (Threshold: ${threshold}%)"
else
    echo "Disk usage is normal : ${usage}%"
fi