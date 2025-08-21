#!/usr/bin/env bash
# Usage:
#   echo 'llw0: flags=8863<UP,BROADCAST,SMART,RUNNING,SIMPLEX,MULTICAST>' | ./awk_parser.sh
#   OR: ./awk_parser.sh iface_dump.txt

awk '
  match($0, /<[^>]+>/) {
    s = substr($0, RSTART+1, RLENGTH-2)
    print s
  }
' "${1:-/dev/stdin}"

