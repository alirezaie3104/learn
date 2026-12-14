#!/usr/bin/env bash
# Create a numbered exercise folder from the template.
# Usage:  bash scripts/new-exercise.sh <topic> <name>
# Example: bash scripts/new-exercise.sh python reverse-string
set -euo pipefail
[ $# -eq 2 ] || { echo "Usage: $0 <topic> <name>" >&2; exit 1; }

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOPIC_DIR="$ROOT/exercises/$1"
mkdir -p "$TOPIC_DIR"
COUNT=$(find "$TOPIC_DIR" -mindepth 1 -maxdepth 1 -type d -name '[0-9][0-9][0-9]-*' | wc -l)
DIR="$TOPIC_DIR/$(printf '%03d' $((COUNT + 1)))-$2"
mkdir -p "$DIR"

sed -e "s/^# نام تمرین/# $2/" \
    -e "s/^- \*\*موضوع:\*\*.*/- **موضوع:** $1/" \
    "$ROOT/templates/exercise.md" > "$DIR/README.md"
echo "Created ${DIR#"$ROOT"/}"
