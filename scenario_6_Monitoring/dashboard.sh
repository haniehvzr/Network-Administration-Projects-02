#!/bin/bash

while true
do
    clear

    echo -e "\e[32m========================================\e[0m"
    echo -e "\e[32m          NETWORK DASHBOARD             \e[0m"
    echo -e "\e[32m========================================\e[0m"

    echo ""
    echo "Date: $(date)"

    echo ""
    echo "1. Network Interfaces and IPs"
    ip -br addr

    echo ""
    echo "2. Active Connections"
    ss -ntu 2>/dev/null | tail -n +2 | grep -c .

    echo ""
    echo "3. Open Ports"
    ss -tuln 2>/dev/null

    echo ""
    echo "4. DNS Servers"
    [ -r /etc/resolv.conf ] && grep nameserver /etc/resolv.conf || echo "N/A"

    echo ""
    echo "5. Latest 5 Log Entries"
    sudo -n tail -n 5 /var/log/syslog 2>/dev/null || echo "(no access)"

    echo ""
    echo -e "\e[32mDashboard refreshes every 10 seconds\e[0m"
    echo "Press Ctrl+C to exit"

    sleep 10
done