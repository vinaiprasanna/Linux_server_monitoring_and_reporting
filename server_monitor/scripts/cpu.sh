#!/bin/bash

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat

total=$((cpu + user + nice + system + irq + softirq + steal + rest))

idle_total=$((idle + iowait))

sleep 1

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat

total2=$((cpu + user + nice + system + irq + softirq + steal + rest))

idle_total2=$((idle + iowait))

usage=$(( (100 * ( (total2 - total) - (idle_total2 - idle_total) )) / ((total2 - total)) ))

echo "Usage = $usage"
cores=$(nproc)
times=$(uptime)

echo "The CPU has $cores cores and running for $times"

if [[ "$usage" -ge 80 ]]; then
    echo "WARNING: high cpu usage"
else
    echo "normal CPU usage"
fi