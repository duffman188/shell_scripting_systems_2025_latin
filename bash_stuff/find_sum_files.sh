#!/usr/bin/env bash

total_bytes=0
file_count=0

add_to_total() {
  local sz=${1-}
  [[ -n "$sz" ]] || return 0
  [[ "$sz" =~ ^[0-9]+$ ]] || return 0
  total_bytes=$(( total_bytes + sz ))
}

# check for two arguments
if [[ $# -ne 2 ]]; then
  echo "usage: $0 '\\*.ext' /path/to/dir" >&2
  exit 1
fi

pattern=$1      # keep quoted so the shell doesn't expand it
directory=$2

# check directory
if [[ ! -d "$directory" ]]; then
  echo "Error: $directory is not valid or doesn't exist" >&2
  exit 2
fi

# finding matching files (regular files only), robust to spaces/newlines
while IFS= read -r -d '' file; do
  size=$(stat -c%s "$file" 2>/dev/null) || size=
  add_to_total "$size"
  ((file_count++))
done < <(find "$directory" -type f -name "$pattern" -print0)

echo "Found $file_count $pattern files under directory $directory total $total_bytes bytes"
exit 0

