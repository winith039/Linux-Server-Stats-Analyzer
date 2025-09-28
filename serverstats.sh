#!/bin/bash

echo "===== Server Performance Stats ====="

cpu_usage=$(top -bn1 | grep 'Cpu(s)' | awk -F',' '{for(i=1;i<=NF;i++){if($i ~ /id/){printf "%.1f\n", 100-$i}}}')
echo "CPU Usage: $cpu_usage%"

# Memory Usage
free -m | awk 'NR==2{used=$3; total=$2; perc=used/total*100; printf "Memory Usage: %dMB / %dMB (%.1f%%)\n", used, total, perc}'

# Disk Usage
df -h / | awk 'NR==2{printf "Disk Usage: %s / %s (%s)\n", $3, $2, $5}'

# Top 5 processes by CPU
echo ""
echo "Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

# Top 5 processes by Memory
echo ""
echo "Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo "===================================="
