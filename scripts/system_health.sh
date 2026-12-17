#!/bin/bash

echo "=================================="
echo "       SYSTEM HEALTH REPORT"
echo "=================================="

# 1. CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

echo ""
echo "CPU Usage: ${CPU_USAGE}%"

# 2. Memory Usage
MEMORY=$(free | awk '/Mem:/ {printf "%.2f", ($3/$2)*100}')

echo "Memory Usage: ${MEMORY}%"

# 3. Disk Usage
DISK=$(df -h / | awk 'NR==2 {print $5}')

echo "Disk Usage: ${DISK}"

# 4. Running Processes
PROCESSES=$(ps -e --no-headers | wc -l)

echo "Running Processes: ${PROCESSES}"

echo ""
echo "=================================="

# Threshold Alerts
if awk "BEGIN {exit !($CPU_USAGE > 80)}"; then
    echo "WARNING: High CPU Usage!"
fi

if awk "BEGIN {exit !($MEMORY > 80)}"; then
    echo "WARNING: High Memory Usage!"
fi

if [ "${DISK%\%}" -gt 80 ]; then
    echo "WARNING: High Disk Usage!"
fi

echo "Health Check Completed."
echo "=================================="
