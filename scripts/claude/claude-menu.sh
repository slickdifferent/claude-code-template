#!/usr/bin/env bash
# FILE: scripts/claude/claude-menu.sh
set -euo pipefail

echo ""
echo "Claude Menu (repo: $(basename "$(pwd)"))"
echo "1) Start NEW session (current directory)"
echo "2) CONTINUE most recent session (current directory)"
echo "3) RESUME from picker (current repo)"
echo "4) RESUME by name"
echo "5) Exit"
echo ""

read -r -p "Select [1-5]: " choice

case "${choice}" in
  1)
    exec claude
    ;;
  2)
    exec claude --continue
    ;;
  3)
    exec claude --resume
    ;;
  4)
    read -r -p "Session name: " session_name
    exec claude --resume "${session_name}"
    ;;
  5)
    exit 0
    ;;
  *)
    echo "Invalid choice." >&2
    exit 1
    ;;
esac

