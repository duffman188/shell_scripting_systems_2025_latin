#!/bin/bash

# Usage: ./combine_all_scripts.sh [output_file]
output="${1:-all_scripts_combined.sh}"

# Start fresh
echo "#!/bin/bash" > "$output"
echo "# Combined script generated on $(date)" >> "$output"
echo "" >> "$output"

# Loop over all candidate files in the current directory
for file in *; do
  # Skip the output file itself
  [[ "$file" == "$output" ]] && continue

  # Skip non-regular files
  [[ ! -f "$file" ]] && continue

  # Check for .sh extension OR shebang line at top
  if [[ "$file" == *.sh ]] || grep -qE '^#!.*(bash|sh)' "$file"; then
    echo "### === File: $file ===" >> "$output"
    cat "$file" >> "$output"
    echo -e "\n\n" >> "$output"
  fi
done

chmod +x "$output"
echo "✅ Combined scripts saved to: $output"

