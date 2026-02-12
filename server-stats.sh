#!/bin/bash


echo "    SERVER PERFORMANCE STATISTICS"


# 1. CPU Usage (Calculé via l'IDLE de la commande top)
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print $1}')
CPU_USAGE=$(echo "100 - $CPU_IDLE" | bc)
echo "Total CPU Usage: $CPU_USAGE%"

# 2. Memory Usage
echo -e "\n--- Memory Usage ---"
free -m | grep "Mem:" | awk '{printf "Used: %dMB, Free: %dMB (%.2f%%)\n", $3, $4, $3*100/$2}'

# 3. Disk Usage
echo -e "\n--- Disk Usage ---"
df -h | grep "/$" | awk '{printf "Used: %s, Free: %s (Usage: %s)\n", $3, $4, $5}'

# 4. Top 5 Processes by CPU
echo -e "\n--- Top 5 Processes by CPU ---"
ps -eo pid,cmd,%cpu --sort=-%cpu | head -n 6

# 5. Top 5 Processes by Memory
echo -e "\n--- Top 5 Processes by Memory ---"
ps -eo pid,cmd,%mem --sort=-%mem | head -n 6


echo -e "\n--- OS & System Info ---"
echo "OS Version: $(grep "^PRETTY_NAME" /etc/os-release | cut -d'"' -f2)"
echo "Uptime: $(uptime -p)"
echo "Load Average: $(uptime | awk -F'load average:' '{print $2}')"
echo "Logged in users: $(who | wc -l)"

