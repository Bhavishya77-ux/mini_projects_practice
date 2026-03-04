#!/bin/bash
echo "========================="
echo "    SYSTEM MONITOR       "
echo "========================="
echo ""
echo "CPU USAGE:"
top -bn1 | grep "Cpu(s)"
echo ""
echo "Memory Usage:"
free -h
echo ""
echo "Disk Usage:"
df -h
echo ""
echo "Top 5 processes by memory:"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6
echo ""
echo "Active Network Connections:"
ss -tunap | head -n 10
echo ""
