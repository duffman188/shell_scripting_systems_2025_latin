#!/usr/bin/env bash
# Usage: ./find_exec.sh [start_dir]
# Prints rm commands for files > 200K (does NOT delete).

DIR="${1:-.}"
find "$DIR" -type f -size +200k -exec printf 'rm -f "%s"\n' {} \;

