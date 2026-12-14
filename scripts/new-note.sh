#!/usr/bin/env bash
# Create a numbered note from the template.
# Usage:  bash scripts/new-note.sh <topic> <name>
# Example: bash scripts/new-note.sh python list-comprehension
set -euo pipefail
[ $# -eq 2 ] || { echo "Usage: $0 <topic> <name>" >&2; exit 1; }

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$ROOT/notes/$1"
mkdir -p "$DIR"
COUNT=$(find "$DIR" -maxdepth 1 -name '[0-9][0-9]-*.md' | wc -l)
FILE="$DIR/$(printf '%02d' $((COUNT + 1)))-$2.md"

sed -e "s/^- \*\*موضوع:\*\*.*/- **موضوع:** $1/" \
    -e "s/^- \*\*تاریخ:\*\*.*/- **تاریخ:** $(date +%F)/" \
    "$ROOT/templates/note.md" > "$FILE"
echo "Created ${FILE#"$ROOT"/}"
