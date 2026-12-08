
#!/bin/bash

# Author: Ansh Rathore
# Purpose: Generate a system information report

NAME="Ansh Rathore"
ROLL_NO="2601730404"

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

echo "Name: $NAME"
echo "Roll Number: $ROLL_NO"
echo "Date: $(date)"

echo ""
echo "========== CPU INFORMATION =========="

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {print $2; exit}' | xargs)
CPU_CORES=$(nproc)

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"

echo ""
echo "========== MEMORY INFORMATION =========="

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "========== TOP 3 CPU PROCESSES =========="

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "========================================"
echo "Report generated successfully."
echo "========================================"
