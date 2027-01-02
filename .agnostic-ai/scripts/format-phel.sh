#!/bin/sh
# Formats the Phel files an edit left on disk, in Claude Code and Codex.
files=$(agnostic-ai hook paths 2>/dev/null) || exit 0
root=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
here=$(pwd)
cd "$root" || exit 0
[ -x vendor/bin/phel ] || exit 0
printf '%s\n' "$files" | while IFS= read -r file; do
  case "$file" in /*) ;; *) file="$here/$file" ;; esac
  case "$file" in *.phel) [ -f "$file" ] && vendor/bin/phel format --quiet "$file" >/dev/null 2>&1 ;; esac
done
exit 0
