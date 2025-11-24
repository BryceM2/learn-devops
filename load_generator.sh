#!/bin/bash
# Generates load on the application to simulate traffic

URL=${1:-"http://localhost:8080"}  # Default to port 8080 (Cloud Run / Docker default)
echo "Starting load generator against $URL (Press Ctrl+C to stop)..."

while true; do
    # Call root
    curl -s "$URL/" > /dev/null
    
    # Call process (simulates work/errors)
    # Only print the status code
    CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL/process")
    
    if [ "$CODE" == "200" ]; then
        echo -n "."
    else
        echo -n "E"
    fi
    
    # Sleep randomly between 0.1 and 1 second
    sleep $(awk -v min=0.1 -v max=1.0 'BEGIN{srand(); print min+rand()*(max-min)}')
done
echo ""

