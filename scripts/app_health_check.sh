#!/bin/bash

# Application URL
URL=${1:-http://127.0.0.1:8080}

echo "=================================="
echo "    APPLICATION HEALTH CHECK"
echo "=================================="

echo "Checking URL: $URL"

# Check HTTP response
HTTP_STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [ "$HTTP_STATUS" -ge 200 ] && [ "$HTTP_STATUS" -lt 400 ]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
    exit 0
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
    echo "WARNING: Application is not responding properly!"
    exit 1
fi
