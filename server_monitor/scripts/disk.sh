#!/bin/bash

read -r disk_total disk_used disk_avail disk_percent <<< $(df -h / | awk 'NR==2 {print $2, $3, $4, $5}')

echo "Total Disk: $disk_total bytes"
echo "Used Disk: $disk_used bytes"
echo "Available Disk: $disk_avail bytes"
echo "Disk Usage: $disk_percent"

if [[ "$disk_percent" -ge 80 ]]; then
    echo "Warning: High disk usage"
else
    echo "Normal disk usage"
fi

