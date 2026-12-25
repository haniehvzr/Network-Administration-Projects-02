
#!/bin/bash

echo -e "\033[1;36m[INFO] Starting HTTPS Tests...\033[0m"

{

# 1. Send an HTTPS Request
echo -e "\n\033[1;36m========== HTTPS REQUEST ==========\033[0m"

curl -vI --connect-timeout 5 --max-time 15 https://google.com 2>&1


# 2. Inspect the SSL Certificate Chain
echo -e "\n\033[1;36m========== SSL CERTIFICATE CHAIN ==========\033[0m"

echo | timeout 15 openssl s_client -connect google.com:443 \
-servername google.com -showcerts 2>&1 |
grep -E 'depth=|verify return:|Certificate chain|^[[:space:]]*[0-9]+ s:|^[[:space:]]+i:|Verification:|Verify return code:'


# 3. Display the TLS Version
echo -e "\n\033[1;36m========== TLS VERSION ==========\033[0m"

curl -vI --connect-timeout 5 --max-time 15 https://google.com 2>&1 |
grep -E "SSL connection using TLSv"


# 4. Check the SSL Certificate Validity Dates
echo -e "\n\033[1;36m========== CERTIFICATE VALIDITY ==========\033[0m"

echo | timeout 15 openssl s_client -connect google.com:443 \
-servername google.com 2>/dev/null |
openssl x509 -noout -dates

} > https_test_report.txt

echo -e "\033[1;92m[✓] HTTPS tests completed. Report saved to https_test_report.txt\033[0m"
