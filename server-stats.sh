#!/bin/bash

# Server Performance Stats Script

print_header() {
    echo ""
    echo "=========================================="
    echo " $1"
    echo "=========================================="
}

# 1. Stretch Goals: System Overview
print_header "SYSTEM OVERVIEW"

# OS Version
if [ -f /etc/os-release ]; then
    OS_VERSION=$(grep -E '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"')
else
    OS_VERSION=$(uname -a)
fi
echo "OS Version    : $OS_VERSION"
echo "Hostname      : $(hostname)"
echo "Uptime        : $(uptime -p 2>/dev/null || uptime | awk -F'( |,|:)+' '{print $6,$7",",$8,"hours,",$9,"minutes"}')"
echo "Load Average  : $(uptime | awk -F'load average:' '{ print $2 }' | xargs)"
echo "Logged-in Usr : $(who | wc -l) user(s)"

# Failed login attempts (works if user has permission to read auth logs)
if [ -r /var/log/auth.log ]; then
    FAILED_LOGINS=$(grep -c "Failed password" /var/log/auth.log 2>/dev/null || echo 0)
    echo "Failed Logins : $FAILED_LOGINS (from auth.log)"
elif [ -r /var/log/secure ]; then
    FAILED_LOGINS=$(grep -c "Failed password" /var/log/secure 2>/dev/null || echo 0)
    echo "Failed Logins : $FAILED_LOGINS (from secure)"
elif command -v lastb >/dev/null 2>&1 && lastb >/dev/null 2>&1; then
    FAILED_LOGINS=$(lastb | head -n -2 | wc -l)
    echo "Failed Logins : $FAILED_LOGINS (from lastb)"
else
    echo "Failed Logins : Permission denied or log unavailable (try sudo)"
fi

# 2. Total CPU Usage
print_header "CPU USAGE"
# Takes a snapshot using top, extracts the idle percentage (%id), and subtracts from 100
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/")
CPU_USAGE=$(awk "BEGIN {printf \"%.2f\", 100 - $CPU_IDLE}")
echo "Total CPU Usage: ${CPU_USAGE}%"

# 3. Total Memory Usage (Free vs Used including percentage)
print_header "MEMORY USAGE"
free -m | awk 'NR==2{
    total=$2; used=$3; free=$4; available=$7;
    used_pct=(used/total)*100;
    free_pct=(free/total)*100;
    printf "Total : %d MB\n", total
    printf "Used  : %d MB (%.2f%%)\n", used, used_pct
    printf "Free  : %d MB (%.2f%%)\n", free, free_pct
}'

# 4. Total Disk Usage (Free vs Used including percentage)
print_header "DISK USAGE (Root /)"
df -h / | awk 'NR==2{
    printf "Total : %s\n", $2
    printf "Used  : %s (%s)\n", $3, $5
    printf "Free  : %s (%.1f%%)\n", $4, 100-$5
}'

# 5. Top 5 Processes by CPU Usage
print_header "TOP 5 PROCESSES BY CPU USAGE"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6 | awk '{printf "%-8s %-8s %-10s %-10s %s\n", $1, $2, $5, $4, $3}'

# 6. Top 5 Processes by Memory Usage
print_header "TOP 5 PROCESSES BY MEMORY USAGE"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6 | awk '{printf "%-8s %-8s %-10s %-10s %s\n", $1, $2, $4, $5, $3}'

echo " "
