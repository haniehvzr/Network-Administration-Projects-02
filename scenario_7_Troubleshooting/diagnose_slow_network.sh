#!/bin/bash

report="network_performance_diagnosis.txt"

# Find network interface
interface=$(ip route | awk '/default/ {print $5; exit}')

# Create report
echo "Network Performance Diagnosis Report" > "$report"
echo "Date: $(date)" >> "$report"

echo "" >> "$report"
echo "1. Latency and Packet Loss Tests" >> "$report"

servers=("8.8.8.8" "1.1.1.1" "google.com")
any_loss=0
any_high_latency=0

for server in "${servers[@]}"
do
    echo "" >> "$report"
    echo "Testing: $server" >> "$report"

    result=$(ping -c 10 -W 2 "$server" 2>&1)

    echo "$result" | grep -E 'packet loss|rtt|round-trip' >> "$report"

    # FIX: extract numeric loss correctly
    loss=$(echo "$result" | grep -oP '\d+(?=% packet loss)')
    [ -z "$loss" ] && loss=100

    # FIX: extract avg RTT robustly
    avg=$(echo "$result" | awk -F'/' '/min\/avg/ {print $5}')
    [ -z "$avg" ] && avg=0

    if [ "$loss" -gt 0 ]; then
        echo "Warning: Packet loss detected for $server ($loss%)" >> "$report"
        any_loss=1
    fi

    if awk "BEGIN {exit !($avg > 100)}"; then
        echo "Warning: High latency detected for $server (${avg} ms)" >> "$report"
        any_high_latency=1
    fi
done

echo "" >> "$report"
echo "2. DNS Resolution Time" >> "$report"

if command -v dig >/dev/null 2>&1; then
    dns_result=$(dig google.com +stats)
    dns_time=$(echo "$dns_result" | awk '/Query time:/ {print $4}')
else
    dns_time=""
fi

echo "DNS Query Time: ${dns_time:-N/A} ms" >> "$report"

echo "" >> "$report"
echo "3. MTU Check" >> "$report"

mtu=$(ip -o link show "$interface" | awk '{for(i=1;i<=NF;i++) if($i=="mtu") print $(i+1)}')

echo "Interface: $interface" >> "$report"
echo "Interface MTU: $mtu" >> "$report"

# FIX: distinguish ICMP filtering from real MTU problem
if ping -c 1 -W 2 -M do -s 1472 8.8.8.8 > /dev/null 2>&1; then
    echo "MTU Test: Successful (1500 bytes)" >> "$report"
elif ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo "MTU Test: Failed (ICMP works but large packets blocked — possible MTU issue)" >> "$report"
else
    echo "MTU Test: Inconclusive (ICMP blocked or host unreachable)" >> "$report"
fi

echo "" >> "$report"
echo "4. Possible Network Bottlenecks" >> "$report"

if [ "$any_loss" -gt 0 ]; then
    echo "- Packet loss detected. Check network connection or router." >> "$report"
else
    echo "- No packet loss detected on tested servers." >> "$report"
fi

if [ -n "$dns_time" ] && [ "$dns_time" -gt 200 ] 2>/dev/null; then
    echo "- DNS resolution is slow. Check DNS server." >> "$report"
fi

if [ "$any_high_latency" -gt 0 ]; then
    echo "- High latency detected. Check ISP/route quality." >> "$report"
fi

echo "- Check MTU test result for possible packet size problems." >> "$report"

echo "" >> "$report"
echo "Diagnosis completed." >> "$report"

echo "Network diagnosis completed!"
echo "Report saved in $report"