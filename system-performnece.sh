
#!/bin/bash

# ==========================================
# Linux Server Health Check Script
# Author: Linux Administrator
# Purpose: Basic System Performance Monitoring
# ==========================================

HOSTNAME=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "=========================================="
echo "       LINUX SERVER HEALTH CHECK"
echo "=========================================="
echo "Hostname : $HOSTNAME"
echo "Date     : $DATE"
echo "=========================================="

# 1. Uptime and Load Average
echo -e "\n[1] SYSTEM UPTIME & LOAD"
uptime
echo "Load Average:"
cat /proc/loadavg

# 2. CPU Usage
echo -e "\n[2] CPU INFORMATION"
lscpu | grep -E '^CPU\(s\)|Model name'
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)" | head -1

# 3. Memory Usage
echo -e "\n[3] MEMORY UTILIZATION"
free -h

# 4. Disk Usage
echo -e "\n[4] DISK UTILIZATION"
df -hT -x tmpfs -x devtmpfs

# 5. Inode Usage
echo -e "\n[5] INODE UTILIZATION"
df -ih -x tmpfs -x devtmpfs

# 6. Top 5 CPU Consuming Processes
echo -e "\n[6] TOP 5 CPU CONSUMING PROCESSES"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

# 7. Top 5 Memory Consuming Processes
echo -e "\n[7] TOP 5 MEMORY CONSUMING PROCESSES"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -6

# 8. Filesystem and Block Devices
echo -e "\n[8] BLOCK DEVICE INFORMATION"
lsblk

# 9. Network Information
echo -e "\n[9] NETWORK INFORMATION"
ip -br addr
echo "Network Statistics:"
ip -s link

# 10. Failed Systemd Services
echo -e "\n[10] FAILED SERVICES"
systemctl --failed --no-pager

# 11. Zombie Processes
echo -e "\n[11] ZOMBIE PROCESSES"
ps -eo pid,ppid,stat,comm | awk '$3 ~ /^Z/'

# 12. Recent System Errors
echo -e "\n[12] RECENT SYSTEM ERRORS"
journalctl -p err -n 10 --no-pager 2>/dev/null

# 13. Swap Usage
OBOBOBOBOBOBOBOBecho -e "\n[13] SWAP UTILIZATION"
OBOBswapon --show
free -h | grep Swap
OBOBOBOBOB
echo -e "\n=========================================="
OBOBecho "       HEALTH CHECK COMPLETED"
OBOBecho "=========================================="

