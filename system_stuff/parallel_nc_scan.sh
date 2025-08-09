#!/usr/bin/env bash
# parallel_nc_scan.sh — scan ports 20–25 across a CIDR using GNU parallel + nc
# Usage:
#   ./parallel_nc_scan.sh [CIDR_or_IP]
# Env:
#   MAX_JOBS=50 DRY_RUN=0 VERBOSE=0 PROGRESS=0 PORT_RANGE=20-25

set -euo pipefail

CIDR_OR_IP="${1:-192.168.1.0/24}"
MAX_JOBS="${MAX_JOBS:-50}"
DRY_RUN="${DRY_RUN:-0}"
VERBOSE="${VERBOSE:-0}"
PROGRESS="${PROGRESS:-0}"
PORT_RANGE="${PORT_RANGE:-20-25}"

command -v parallel >/dev/null || { echo "Error: GNU parallel not found."; exit 1; }
command -v nc >/dev/null || { echo "Error: nc (netcat) not found."; exit 1; }

# Pick timeout flag for your nc
if nc -h 2>&1 | grep -qE ' -G '; then
  NC_TIMEOUT_FLAG="-G 1"   # macOS/BSD nc
else
  NC_TIMEOUT_FLAG="-w 1"   # GNU/OpenBSD nc
fi

# Accept either "A.B.C.D/prefix" or plain "A.B.C.D" (treat as /32)
if [[ "$CIDR_OR_IP" == */* ]]; then
  base_ip="${CIDR_OR_IP%/*}"
  prefix="${CIDR_OR_IP#*/}"
else
  base_ip="$CIDR_OR_IP"
  prefix="32"
fi

IFS='.' read -r o1 o2 o3 o4 <<< "$base_ip" || { echo "Bad IP: $base_ip"; exit 1; }
[[ -n "${o1:-}" && -n "${o2:-}" && -n "${o3:-}" && -n "${o4:-}" ]] || { echo "Bad IP: $base_ip"; exit 1; }

if [[ "$prefix" != "24" && "$prefix" != "32" ]]; then
  echo "Error: supports only /24 or /32. You gave /$prefix."
  exit 1
fi

net="${o1}.${o2}.${o3}"

generate_commands() {
  if [[ "$prefix" == "32" ]]; then
    last="$o4"
    ip="${net}.${last}"
    echo "nc -znv ${NC_TIMEOUT_FLAG} -n ${ip} ${PORT_RANGE}"
  else
    # /24: scan 1..254 (skip .0 and .255)
    for last in $(seq 1 254); do
      ip="${net}.${last}"
      echo "nc -znv ${NC_TIMEOUT_FLAG} -n ${ip} ${PORT_RANGE}"
    done
  fi
}

if [[ "$DRY_RUN" == "1" ]]; then
  echo "# DRY RUN — commands that would run:"
  generate_commands
  exit 0
fi

PAR_FLAGS=(--jobs "$MAX_JOBS" --tag --line-buffer)
[[ "$PROGRESS" == "1" ]] && PAR_FLAGS+=(--progress)

if [[ "$VERBOSE" == "1" ]]; then
  # Show everything (timeouts/refused/etc.)
  generate_commands | parallel "${PAR_FLAGS[@]}" 2>&1
else
  # Show only opens/successes (typical nc strings)
  generate_commands | parallel "${PAR_FLAGS[@]}" 2>&1 \
    | grep -E "open|succeeded|Connected" || true
fi

