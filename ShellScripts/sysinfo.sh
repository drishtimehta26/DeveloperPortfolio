#!/bin/bash
# Author: Drishti Mehta

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Drishti Mehta"
echo "Roll Number: 2601010158"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION:"
sysctl -n machdep.cpu.brand_string
sysctl -n hw.ncpu

echo ""
echo "MEMORY INFORMATION:"
memory_pressure | head -5

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps aux | sort -nrk 3 | head -4

echo ""
echo "Report generated successfully."
