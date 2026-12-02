#!/bin/bash
# Author: Heena Ranolia
# Description: System Information Report

echo "=================================================="
echo "Name: Heena Ranolia | Roll No: <Your-Roll-No> | Date: $(date)"
echo "=================================================="

CPU_MODEL=$(lscpu 2>/dev/null | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
[ -z "$CPU_MODEL" ] && CPU_MODEL=$(wmic cpu get Name 2>/dev/null | awk 'NR==2 {print; exit}')
CPU_CORES=$(nproc 2>/dev/null || echo "N/A")

echo "CPU Model: ${CPU_MODEL:-N/A}"
echo "CPU Cores: $CPU_CORES"

if free -h >/dev/null 2>&1; then
    MEM_SUMMARY=$(free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}')
else
    MEM_SUMMARY=$(powershell -NoProfile -Command "Get-CimInstance Win32_OperatingSystem | ForEach-Object { '{0:N1} GB Total | {1:N1} GB Used' -f (\$_.TotalVisibleMemorySize/1MB), ((\$_.TotalVisibleMemorySize-\$_.FreePhysicalMemory)/1MB) }" 2>/dev/null || echo "Unavailable")
fi
echo "Memory: $MEM_SUMMARY"

echo "Top 3 Processes by CPU Usage:"
if ps -eo pid,comm,%cpu --sort=-%cpu >/dev/null 2>&1; then
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
else
    ps -ef | head -n 4
fi

echo "=================================================="
echo "Report generated successfully."
