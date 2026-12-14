#!/usr/bin/env bash
# Clone (or update) the learn repository on this computer and configure Git.
# Usage:  bash setup.sh [target-dir]
set -euo pipefail

REPO_URL="https://github.com/alirezaie3104/learn.git"
TARGET="${1:-$HOME/learn}"

if ! command -v git >/dev/null 2>&1; then
  echo "Git is not installed. See docs/getting-started.md" >&2
  exit 1
fi

if [ -d "$TARGET/.git" ]; then
  echo "Updating $TARGET ..."
  git -C "$TARGET" pull --ff-only
else
  echo "Cloning into $TARGET ..."
  git clone "$REPO_URL" "$TARGET"
fi

if [ -z "$(git config --global user.name || true)" ]; then
  read -rp "Git user.name: " name < /dev/tty
  git config --global user.name "$name"
fi
if [ -z "$(git config --global user.email || true)" ]; then
  read -rp "Git user.email (GitHub no-reply recommended): " email < /dev/tty
  git config --global user.email "$email"
fi

git -C "$TARGET" config pull.rebase false
echo "Done. Repository is at: $TARGET"
