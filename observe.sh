#!/bin/bash
echo "=== RAM ==="
free -h
echo "=== DISK ==="
df -h /
echo "=== LOAD ==="
uptime
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ $USAGE -gt 80 ]; then
  echo "AMARAN: Disk penuh!"
else
  echo "Disk okay"
fi
echo "$(date '+%F %T') Disk: ${USAGE}%" >> ~/pantau.log
