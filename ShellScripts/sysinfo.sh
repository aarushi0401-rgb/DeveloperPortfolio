#!/bin/bash

# System Information Script

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo ""
echo "Date and Time:"
date

echo ""
echo "Operating System:"
uname -s

echo ""
echo "Kernel Information:"
uname -r

echo ""
echo "Computer Name:"
hostname

echo ""
echo "System Architecture:"
uname -m

echo ""
echo "Processor Information:"
if [[ "$(uname -s)" == "Darwin" ]]; then
    sysctl -n machdep.cpu.brand_string
else
    grep -m 1 "model name" /proc/cpuinfo
fi

echo ""
echo "Memory Information:"
if [[ "$(uname -s)" == "Darwin" ]]; then
    sysctl -n hw.memsize
else
    free -h
fi

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "=================================="
echo "       END OF REPORT"
echo "=================================="