#!/bin/bash

API="https://jsonplaceholder.typicode.com"
REPORT="http_methods_report.txt"

echo "HTTP METHODS AND API TESTING REPORT" > "$REPORT"
echo "============================================" >> "$REPORT"

echo "" >> "$REPORT"
echo "1. GET METHOD TEST" >> "$REPORT"
echo "--------------------------------------------" >> "$REPORT"
curl -i -s -X GET "$API/posts/1" >> "$REPORT"
echo -e "\n" >> "$REPORT"

echo "2. POST METHOD TEST" >> "$REPORT"
echo "--------------------------------------------" >> "$REPORT"
curl -i -s -X POST "$API/posts" \
-H "Content-Type: application/json" \
-d '{"title":"test","body":"content","userId":1}' >> "$REPORT"
echo -e "\n" >> "$REPORT"

echo "3. PUT METHOD TEST" >> "$REPORT"
echo "--------------------------------------------" >> "$REPORT"
curl -i -s -X PUT "$API/posts/1" \
-H "Content-Type: application/json" \
-d '{"title":"updated","body":"new content","userId":1}' >> "$REPORT"
echo -e "\n" >> "$REPORT"

echo "4. DELETE METHOD TEST" >> "$REPORT"
echo "--------------------------------------------" >> "$REPORT"
curl -i -s -X DELETE "$API/posts/1" >> "$REPORT"
echo -e "\n" >> "$REPORT"

echo "5. HTTP RESPONSE STATUS CODES" >> "$REPORT"
echo "--------------------------------------------" >> "$REPORT"

echo "GET Status Code: $(curl -o /dev/null -s -w "%{http_code}" "$API/posts/1")" >> "$REPORT"

echo "POST Status Code: $(curl -o /dev/null -s -w "%{http_code}" -X POST "$API/posts" -H "Content-Type: application/json" -d '{"title":"test","body":"content","userId":1}')" >> "$REPORT"

echo "PUT Status Code: $(curl -o /dev/null -s -w "%{http_code}" -X PUT "$API/posts/1" -H "Content-Type: application/json" -d '{"title":"updated","body":"new content","userId":1}')" >> "$REPORT"

echo "DELETE Status Code: $(curl -o /dev/null -s -w "%{http_code}" -X DELETE "$API/posts/1")" >> "$REPORT"

echo "404 Status Code: $(curl -o /dev/null -s -w "%{http_code}" "$API/invalid-url")" >> "$REPORT"
echo "500 Status Code: $(curl -o /dev/null -s -w "%{http_code}" https://httpbin.org/status/500)" >> "$REPORT"
echo -e "\n6. HTTP RESPONSE HEADERS" >> "$REPORT"
echo "--------------------------------------------" >> "$REPORT"
echo "Response headers are displayed in the output of each request above." >> "$REPORT"

echo -e "\n============================================" >> "$REPORT"
echo "TESTING COMPLETED" >> "$REPORT"

echo "Tests completed! Report saved to $REPORT"