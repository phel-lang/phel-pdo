#!/bin/sh
# Blocks edits to files that need a confirmation first, in Claude Code and Codex.
agnostic-ai hook paths --action 2>/dev/null | cut -f2 | while IFS= read -r file; do
  case "/$file" in
    */release.sh | */.github/* | */composer.lock)
      echo "Protected file: $file. Ask the user to confirm the edit first." >&2
      exit 2 ;;
  esac
done
