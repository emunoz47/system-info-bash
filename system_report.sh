#!/bin/bash

echo "==================== System Information Report ===================="
echo

# System Hostname
echo "Hostname:"
hostname
echo

# Operating System
echo "Operating System:"
lsb_release -a 2>/dev/null || cat /etc/os-release
echo

# System Uptime
echo "System Uptime:"
uptime -p
echo

# Kernel Version
echo "Linux Kernel Version:"
uname -r
echo

# CPU Information
echo "CPU Information:"
lscpu | grep -E 'Model name|Architecture|CPU\(s\)'
echo

# Memory Information (Human-readable)
echo "Memory (Available / Free):"
free -h
echo

# Network Interface IP & MAC info
echo "Network Information:"
ip -br address show
echo

# Filesystem Utilization (Human-readable)
echo "Filesystem Utilization:"
df -hT
echo

# Last five lines of the general log with 'error' (case-insensitive)
echo "Last five 'error' log entries:"
sudo grep -i "error" /var/log/syslog | tail -5
echo

# Extra System Information
echo "==== Additional System Info ===="
echo "Current logged-in users:"
who
echo

echo "System Load Averages:"
uptime
echo

echo "Top 5 Memory-Consuming Processes:"
ps aux --sort=-%mem | head -6
echo

echo "==================== End of Report ===================="
