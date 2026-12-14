#!/usr/bin/env bash
# macOS: dois cliques no Finder abrem o VideoStudio Terminal Version no Terminal
cd "$(dirname "$0")" || exit 1
./videostudio.sh "$@"
status=$?
if [ $status -ne 0 ]; then
    read -r -p "Press Enter to close..."
fi
exit $status
