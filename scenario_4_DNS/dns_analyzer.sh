#!/bin/bash

domains=("google.com" "github.com" "stackoverflow.com" "linkedin.com")

report="dns_analysis_report.txt"

echo "DNS Analysis Report" > "$report"
echo "Date: $(date)" >> "$report"
echo "" >> "$report"

printf "%-20s %-50s %-20s %-15s %-60s\n" \
"Domain" "IP Addresses (TTL)" "DNS Server" "Response Time" "Name Servers" >> "$report"

echo "------------------------------------------------------------------------------------------------------------------------------------------------" >> "$report"

for domain in "${domains[@]}"
do
    result=$(dig +time=5 +tries=1 "$domain" A)

    # FIX: safer IP extraction with fallback
    ips=$(echo "$result" | awk '$4 == "A" {
        printf "%s%s (TTL: %ss)", sep, $5, $2
        sep=", "
    }')
    [ -z "$ips" ] && ips="(no A record)"

    # FIX: extract only the IP part of SERVER line
    dns_server=$(echo "$result" | awk '/^;; SERVER:/ {
        sub(/^;; SERVER: /, "")
        sub(/#.*/, "")
        print $1
    }')
    [ -z "$dns_server" ] && dns_server="N/A"

    response_time=$(echo "$result" | awk '/^;; Query time:/ {print $4, $5}')
    [ -z "$response_time" ] && response_time="N/A"

    name_servers=$(dig +time=5 +tries=1 +short "$domain" NS | paste -sd ',' -)
    [ -z "$name_servers" ] && name_servers="N/A"

    printf "%-20s %-50s %-20s %-15s %-60s\n" \
    "$domain" "$ips" "$dns_server" "$response_time" "$name_servers" >> "$report"
done

echo "" >> "$report"
echo "Note: TTL values are from the local resolver cache and may be low." >> "$report"
echo "DNS analysis completed." >> "$report"

echo "DNS analysis completed successfully!"
echo "Report saved in $report"