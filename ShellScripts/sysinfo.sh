#!/bin/bash
# Author: Anshul Jain (Roll No: 2601410019)
# Description: Prints workstation summary, CPU info, memory usage, and top 3 CPU processes.

echo "=================================================="
echo "Name: Anshul Jain | Roll No: 2601410019"
echo "Date & Time: $(date)"
echo "=================================================="

echo ""
echo "--- CPU Information ---"
lscpu | grep -E "Model name:|CPU\(s\):"

echo ""
echo "--- Memory Usage ---"
free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3 " | Free: " $4}'

echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "=================================================="
echo "System report completed."
