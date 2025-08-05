#!/bin/bash

while IFS= read -r line; do
    url=$(echo "$line" | sed -n 's/.*"url"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
    status=$(echo "$line" | sed -n 's/.*"status"[[:space:]]*:[[:space:]]*\([0-9]*\).*/\1/p')
    if [[ -n "$url" && -n "$status" ]]; then
        echo "URL: $url    Status: $status"
    fi
done

