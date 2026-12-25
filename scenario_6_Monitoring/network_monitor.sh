#!/bin/bash

interface=$(ip route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1)}')
[ -z "$interface" ] && interface=$(ip route | awk '/default/ {print $5; exit}')

if [ -z "$interface" ]; then
    echo "ERROR: Could not detect network interface."
    exit 1
fi

log="monitoring_log.txt"

echo "Network Monitoring Started"
echo "Interface: $interface"

while true
do
    echo "----------------------------------------" >> "$log"
    echo "Date: $(date)" >> "$log"
    echo "Interface: $interface" >> "$log"

    # Read stats (start of 5s window)
    read rx1 tx1 < <(awk -v iface="$interface" '
        { gsub(":", "", $1); if ($1 == iface) print $2, $10 }
    ' /proc/net/dev)

    if [ -z "$rx1" ] || [ -z "$tx1" ]; then
        echo "WARNING: interface $interface not found in /proc/net/dev" >> "$log"
        sleep 5
        continue
    fi

    # FIX: iftop runs 1s inside the 5s window, so total period stays ~5s
    echo "Top 5 IP Traffic:" >> "$log"

    if sudo -n true 2>/dev/null && command -v iftop >/dev/null 2>&1; then
        sudo -n iftop -t -s 1 -n -N -i "$interface" 2>/dev/null |
            grep '=>' | head -n 5 >> "$log"
    else
        echo "iftop unavailable or sudo requires password" >> "$log"
    fi

    sleep 4

    # Read stats again (end of 5s window)
    read rx2 tx2 < <(awk -v iface="$interface" '
        { gsub(":", "", $1); if ($1 == iface) print $2, $10 }
    ' /proc/net/dev)

    download=$(( (rx2 - rx1) / 5 / 1024 ))
    upload=$(( (tx2 - tx1) / 5 / 1024 ))

    echo "Download: $download KB/s" >> "$log"
    echo "Upload: $upload KB/s" >> "$log"

    connections=$(ss -ntu 2>/dev/null | tail -n +2 | grep -c .)
    echo "Active Connections: $connections" >> "$log"

    echo "Top Traffic Connections:" >> "$log"

    echo "Monitoring data saved."
done