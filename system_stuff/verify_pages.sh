#!/bin/bash

# Reads from stdin
# Expects line-delimited JSON with fields: "url", "status"

while IFS= read -r line; do
    # Extract values using jq
    url=$(echo "$line" | jq -r '.url')
    expected_status=$(echo "$line" | jq -r '.status')

    # Skip if url or status is null
    if [[ "$url" == "null" || "$expected_status" == "null" ]]; then
        continue
    fi

    # Get the actual HTTP status code with curl
    actual_status=$(curl -o /dev/null -s -w "%{http_code}" "$url")

    # Compare and print if different
    if [[ "$expected_status" != "$actual_status" ]]; then
        echo "$url (expected: $expected_status, actual: $actual_status)"
    fi
done

