
#!/bin/bash

# ==========================================
# LINUX PROCESS HEALTH CHECK
# ==========================================

HOST=$(hostname)
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "=========================================="
echo "       PROCESS HEALTH CHECK"
echo "=========================================="

echo "Hostname : $HOST"
echo "Date     : $DATE"

# 1. Total Running Processes
echo -e "\n[1] TOTAL PROCESS COUNT"

ps -e --no-headers | wc -l

# 2. Process Status Summary
echo -e "\n[2] PROCESS STATUS SUMMARY"

ps -eo stat= | awk '
{
    status = substr($1,1,1)
    count[status]++
}
END {
    print "Running       :", count["R"]+0
    print "Sleeping      :", count["S"]+0
    print "Uninterruptible:", count["D"]+0
    print "Stopped       :", count["T"]+0
    print "Zombie        :", count["Z"]+0
}'

# 3. Top 10 CPU Consuming Processes
echo -e "\n[3] TOP 10 CPU CONSUMING PROCESSES"

ps -eo pid,ppid,user,stat,%cpu,%mem,comm \
--sort=-%cpu | head -11

# 4. Top 10 Memory Consuming Processes
echo -e "\n[4] TOP 10 MEMORY CONSUMING PROCESSES"

ps -eo pid,ppid,user,stat,%mem,%cpu,comm \
--sort=-%mem | head -11

# 5. Zombie Processes
echo -e "\n[5] ZOMBIE PROCESSES"

ps -eo pid,ppid,stat,comm | awk '$3 ~ /^Z/'

# 6. Process Count by User
echo -e "\n[6] PROCESS COUNT BY USER"

ps -eo user= | sort | uniq -c | sort -nr

# 7. Search Failed/Defunct Processes
echo -e "\n[7] DEFUNCT PROCESSES"

ps -eo pid,ppid,stat,comm | grep -w 'Z' || echo "No zombie processes found"

# 8. Total Process Summary
echo -e "\n[8] PROCESS SUMMARY"

ps -e --no-headers | wc -l

echo -e "\n=========================================="
echo "       PROCESS CHECK COMPLETED"
echo "=========================================="

