#!/bin/bash
# Post-edit hook: auto-format files after Droid edits them
# Event: PostToolUse (Edit, Create)
#
# This hook runs formatters on files after they're edited.
# Customize the formatters for your project below.

FILE="$1"
EXTENSION="${FILE##*.}"

case "$EXTENSION" in
  ts|tsx|js|jsx|json|css|scss|md)
    if command -v npx &> /dev/null && [ -f "node_modules/.bin/prettier" ]; then
      npx prettier --write "$FILE" 2>/dev/null
    fi
    ;;
  go)
    if command -v gofmt &> /dev/null; then
      gofmt -w "$FILE" 2>/dev/null
    fi
    ;;
  py)
    if command -v black &> /dev/null; then
      black --quiet "$FILE" 2>/dev/null
    elif command -v ruff &> /dev/null; then
      ruff format "$FILE" 2>/dev/null
    fi
    ;;
  rs)
    if command -v rustfmt &> /dev/null; then
      rustfmt "$FILE" 2>/dev/null
    fi
    ;;
esac
