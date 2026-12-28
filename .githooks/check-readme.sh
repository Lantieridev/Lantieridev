#!/bin/sh
# Fails if README.md points at a file under assets/ that does not exist.
cd "$(git rev-parse --show-toplevel)" || exit 1
status=0
for f in $(grep -oE 'assets/[A-Za-z0-9._/-]+' README.md | sort -u); do
  [ -f "$f" ] || { echo "README.md references a missing file: $f"; status=1; }
done
exit $status
