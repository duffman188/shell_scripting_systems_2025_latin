#!/usr/bin/env bash
set -euo pipefail

# Read from stdin or file args into a temp file so each sed sees the same input
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
if [[ $# -gt 0 ]]; then
  cat "$@" > "$tmp"
else
  cat > "$tmp"
fi

# Zip code (5 digits)
sed -nE '/^[0-9]{5}$/p' "$tmp"

# US phone number (e.g., 216-518-1234; area code cannot start with 0/1)
sed -nE '/^[2-9][0-9]{2}-[0-9]{3}-[0-9]{4}$/p' "$tmp"

# Proper noun (capitalized name)
sed -nE '/^[A-Z][a-zA-Z]*$/p' "$tmp"

# IPv4 address (simple)
sed -nE '/^([0-9]{1,3}\.){3}[0-9]{1,3}$/p' "$tmp"

# Website URL (http/https basic)
sed -nE '/^https?:\/\/[A-Za-z0-9._-]+(\.[A-Za-z]{2,})(\/[A-Za-z0-9._~:/?#@!$&'"'"'()*+,;=%-]*)?$/p' "$tmp"

