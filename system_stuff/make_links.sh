#!/bin/bash

# ─── Input Validation ───────────────────────────────────────────────
if [[ $# -ne 2 ]]; then
    echo "Usage: $0 <number_of_links> <target_file>"
    exit 1
fi

num_links=$1
target_file=$2

# Check if the file exists
if [[ ! -f "$target_file" ]]; then
    echo "Error: '$target_file' does not exist."
    exit 1
fi

# ─── Create Links ───────────────────────────────────────────────────
echo "Creating $num_links hard links to '$target_file'..."
link_names=()

for ((i = 1; i <= num_links; i++)); do
    tmp_link=$(mktemp -u link_XXXX)
    ln "$target_file" "$tmp_link"
    link_names+=("$tmp_link")
done

# ─── Report Number of Links ─────────────────────────────────────────
link_count=$(stat --format="%h" "$target_file")
echo "Number of hard links to '$target_file': $link_count"

# ─── Cleanup ────────────────────────────────────────────────────────
echo "Cleaning up temporary links..."
for link in "${link_names[@]}"; do
    rm -f "$link"
done

echo "Done. Original file preserved."

